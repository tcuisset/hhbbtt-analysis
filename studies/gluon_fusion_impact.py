#!/usr/bin/env python3
"""Compare explicit gg templates with inclusive-normalized qq templates.

Run after sourcing setup.sh, using studies/.pixi/envs/default/bin/python.
Outputs are deliberately outside the repository. Only central OS-isolated
histograms are read; denominators are summed over files, never over channels.
"""
import argparse
import csv
import json
import runpy
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.backends.backend_pdf import PdfPages
import numpy as np
import uproot
import hist
import awkward as ak

REPO = Path(__file__).resolve().parents[1]
STORE = Path("/grid_mnt/data__data.polcms/cms/cuisset/cmt")
XS = runpy.run_path(str(REPO / "config/xs_config.py"))["cross_section_dict"]
LUMI = 59741.
CHANNELS = ("etau", "mutau", "tautau")
CATEGORIES = ("resolved_1b_HPSTau", "resolved_2b_HPSTau", "boosted_bb_HPSTau", "boosted_bb_boostedTau")
MASSES = (500, 1000, 2000, 3000, 5000)


def audit_ggzz(output):
    folder=REPO.parent/'jobs/GGToZZTo2B2Tau_fullsim_UL18_10k/merged_NanoAOD_100MB'
    audit=[]
    for path in sorted(folder.glob('*.root')):
        with uproot.open(path) as f:
            a=f['Events'].arrays(['LHEPart_pdgId','LHEPart_status','GenPart_pdgId','GenPart_genPartIdxMother'])
        ids=a.GenPart_pdgId;m=a.GenPart_genPartIdxMother
        parent=ids[ak.where(m>=0,m,0)]
        has={pid:ak.any((ids==pid)&(parent==23)&(m>=0),axis=1) for pid in [5,-5,15,-15]}
        bbtt=has[5]&has[-5]&has[15]&has[-15]
        stable=ak.sum((a.LHEPart_pdgId==23)&(a.LHEPart_status==1),axis=1)==2
        if not bool(ak.all(bbtt&stable)):
            raise ValueError(f'Unexpected ggZZ decay content: {path}')
        audit.append(dict(path=str(path),events=len(a),bbtautau=int(ak.sum(bbtt)),two_stable_lhe_z=int(ak.sum(stable))))
    if not audit:raise FileNotFoundError(folder)
    (output/'generator_audit.json').write_text(json.dumps(audit,indent=2))


def read_dataset(config, dataset, category, version, features):
    folder = STORE / "PrePlot" / config / dataset / f"cat_{category}" / version
    result, manifest = {}, []
    for channel in CHANNELS:
        paths = sorted(folder.glob(f"data__{channel}_os_iso_*.root"))
        if not paths:
            raise FileNotFoundError(f"No {channel} inputs in {folder}")
        denom = 0.
        sums = {}
        for path in paths:
            with uproot.open(path) as f:
                denom += float(f["sum_genw"].values()[0])
                available = set(f.keys(recursive=False, cycle=False))
                for feature in features:
                    if feature not in available:
                        continue
                    h = f[f"{feature}/{feature}"]
                    values, edges = h.to_numpy(flow=False)
                    variances = h.variances(flow=False)
                    flow = h.values(flow=True)
                    # Historical PrePlots predate the score clamping now used
                    # by Config.get_object_expression. Fold flow to endpoints
                    # to implement the same [0,1] convention at histogram level.
                    values=values.copy();variances=variances.copy()
                    values[0]+=flow[0];values[-1]+=flow[-1]
                    flowvar=h.variances(flow=True)
                    variances[0]+=flowvar[0];variances[-1]+=flowvar[-1]
                    if feature not in sums:
                        sums[feature] = [values.copy(), variances.copy(), edges]
                    else:
                        if not np.array_equal(edges, sums[feature][2]):
                            raise ValueError("Inconsistent histogram binning")
                        sums[feature][0] += values
                        sums[feature][1] += variances
            manifest.append(str(path))
        if not np.isfinite(denom) or denom <= 0:
            raise ValueError(f"Invalid sum_genw={denom}: {folder}")
        result[channel] = {k: (v[0] / denom, v[1] / denom**2, v[2]) for k, v in sums.items()}
    # Check all channels expose the same features.
    if len({tuple(sorted(v)) for v in result.values()}) != 1:
        raise ValueError("Different features across channels")
    result["combined"] = {}
    for feature in result["etau"]:
        parts = [result[ch][feature] for ch in CHANNELS]
        result["combined"][feature] = (sum(p[0] for p in parts), sum(p[1] for p in parts), parts[0][2])
    return result, manifest


def scale(data, xs):
    return {ch: {k: (v[0] * xs * LUMI, v[1] * (xs * LUMI)**2, v[2])
                 for k, v in features.items()} for ch, features in data.items()}


def add(a, b):
    return {ch: {k: (v[0] + b[ch][k][0], v[1] + b[ch][k][1], v[2])
                 for k, v in features.items()} for ch, features in a.items()}


def metric(q, g, f, mask):
    qv, gv = float(q[0][mask].sum()), float(g[0][mask].sum())
    qvar, gvar = float(q[1][mask].sum()), float(g[1][mask].sum())
    mixed = (1-f)*qv + gv
    ratio = mixed/qv if qv > 0 else None
    return dict(baseline=qv, baseline_mc_error=qvar**.5, gg=gv, gg_mc_error=gvar**.5,
                qq_only=(1-f)*qv, mixture=mixed, ratio=ratio,
                # Sumw2 gives zero for an unpopulated MC tail. This is not a
                # zero-uncertainty prediction; leave its interval undefined.
                ratio_mc_error=(gvar/qv**2 + gv**2*qvar/qv**4)**.5 if qv > 0 and gvar > 0 else None,
                empty_gg_mc=(gvar == 0),
                gg_neff=gv**2/gvar if gvar > 0 else 0.,
                qq_neff=qv**2/qvar if qvar > 0 else 0.)


def rebin(h, edges):
    centers=(h[2][:-1]+h[2][1:])/2
    return np.histogram(centers, bins=edges, weights=h[0])[0], np.histogram(centers, bins=edges, weights=h[1])[0]


def plot(q, g, fraction, title, pdf, path):
    requested=np.array([0, .2, .4, .5, .6, .7, .8, .9, .95, .97, .98, .99, 1.0000000000000002])
    edges=np.unique([q[2][np.argmin(abs(q[2]-edge))] for edge in requested])
    qv,qvar=rebin(q,edges);gv,gvar=rebin(g,edges)
    centers=(edges[:-1]+edges[1:])/2
    fig,axes=plt.subplots(3,1,figsize=(8,9),sharex=True,gridspec_kw={"height_ratios":[2,2,1]})
    for h,label,color in [(qv/qv.sum() if qv.sum()>0 else qv,"qq shape", "C0"),(gv/gv.sum() if gv.sum()>0 else gv,"gg shape", "C1")]:
        axes[0].stairs(h/np.diff(edges),edges,label=label,color=color)
    axes[0].set_yscale('log');axes[0].set_ylabel('Unit-area density');axes[0].legend()
    for h,label,color in [(qv,"Baseline: inclusive × qq shape","black"),((1-fraction)*qv+gv,"Explicit qq + gg","C3"),(gv,"gg component","C1")]:
        axes[1].stairs(h,edges,label=label,color=color)
    axes[1].set_yscale('log');axes[1].set_ylabel('Events / displayed bin');axes[1].legend(fontsize=8)
    mask=(qv>0)&(gvar>0)
    ratio=np.divide(gv,qv,out=np.full_like(gv,np.nan),where=mask)+1-fraction
    err=np.sqrt(np.divide(gvar,qv**2,out=np.zeros_like(gv),where=mask)+np.divide(gv**2*qvar,qv**4,out=np.zeros_like(gv),where=mask))
    axes[2].errorbar(centers[mask],ratio[mask],yerr=err[mask],fmt='.',color='C3',capsize=2)
    axes[2].axhline(1,color='black',lw=.8);axes[2].set_ylabel('Explicit / baseline');axes[2].set_xlabel('DNN score')
    axes[2].text(.02,.05,'MC stat. errors; empty gg bins omitted',transform=axes[2].transAxes,fontsize=8)
    axes[0].set_title(title+'\n2018, 59.741 fb$^{-1}$; OS isolated channels')
    fig.tight_layout();pdf.savefig(fig);fig.savefig(path,dpi=140);plt.close(fig)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,default=STORE/'studies/gluon_fusion_261022')
    parser.add_argument('--ggzz-version',default='test_ggZZ_pythia_261022')
    parser.add_argument('--skip-ggzz',action='store_true')
    args=parser.parse_args();args.output.mkdir(parents=True,exist_ok=True)
    if not args.skip_ggzz:audit_ggzz(args.output)
    rows=[];inputs=set();failures=[];binned={}
    jobs=[]
    for cat in CATEGORIES:
        # These ZH inputs include both complementary qq decay filters so that
        # qq and gg represent the same inclusive Z->ee,mumu,tautau final state.
        features=['dnn_ZHbbtt_500bv']+[f'dnn_ZHbbtt_500bv_M{m}' for m in MASSES]
        jobs.append(('ZH',cat,'bul_2018_ZttHbb_v12','ZttHbb_OC90_',
            [('zh_ztt_hbb_signal',XS['zh_ztt_hbb_signal']),('zh_ztt_hbb_background',XS['zh_ztt_hbb_background'])],
            'prod_250516_fixEC','ggZH_HToBB_ZToLL','prod_250516_fixEC',features,XS['ggZH_HToBB_ZToLL']))
        # ZZ-analysis templates: ggZH is also a background here.
        features=(['dnn_ZZ_retrainedBoosted_100b_M'+str(m) for m in MASSES]
                  if cat.endswith('boostedTau') else ['dnn_ZZbbtt_500bv']+[f'dnn_ZZbbtt_500bv_M{m}' for m in MASSES])
        jobs.append(('ZH_in_ZZ',cat,'bul_2018_ZZ_v12','ZZ_EC90_',
            [('zh_hbb_zll',XS['zh_hbb_zll'])],'prod_250516_fixEC' if cat.endswith('boostedTau') else 'prod_260830c_option1',
            'ggZH_HToBB_ZToLL','test_ggZH_originalPNN_261022' if cat.endswith('boostedTau') else 'prod_260830c_option1',
            ['dnn_ZZbbtt_500bv']+[f'dnn_ZZbbtt_500bv_M{m}' for m in MASSES] if cat.endswith('boostedTau') else features,
            XS['ggZH_HToBB_ZToLL']))
        if not args.skip_ggzz:
            # Use zz_bbtt (same signal genfilter and XS) for the resonance PNNs.
            jobs.append(('ZZ',cat,'bul_2018_ZZ_v12','ZZ_EC90_',
                [('zz_bbtt',XS['zz_sl_signal'])],'prod_260830c_option1',
                'ggZZ',args.ggzz_version,features,XS['ggZZ']))
            if cat.endswith('boostedTau'):
                jobs.append(('ZZ_SM',cat,'bul_2018_ZZ_v12','ZZ_EC90_',
                    [('zz_sl_signal',XS['zz_sl_signal'])],'prod_251029_nonres',
                    'ggZZ',args.ggzz_version,['dnn_ZZbbtt_500bv'],XS['ggZZ']))
    with PdfPages(args.output/'comparisons.pdf') as pdf:
        for label,cat,cfg,prefix,qsets,qver,gds,gver,features,gxs in jobs:
            try:
                qq=None
                for ds,xs in qsets:
                    data,paths=read_dataset(cfg,ds,prefix+cat,qver,features)
                    inputs.update(paths); data=scale(data,xs)
                    qq=data if qq is None else add(qq,data)
                gg,paths=read_dataset(cfg,gds,prefix+cat,gver,features)
                inputs.update(paths);gg=scale(gg,gxs)
                fraction=gxs/sum(xs for ds,xs in qsets)
                common=set(qq['combined']) & set(gg['combined'])
                if not common:raise ValueError('No matching DNN features')
                for feature in sorted(common):
                    q,g=qq['combined'][feature],gg['combined'][feature]
                    # Older files stored edges as float32, current files as
                    # float64. Tolerance is much smaller than the narrowest bin.
                    if len(q[2]) != len(g[2]) or not np.allclose(q[2],g[2],rtol=0,atol=1e-7):raise ValueError('qq/gg edges differ')
                    stem=f'{label}_{cat}_{feature}'
                    plot(q,g,fraction,f'{label}: {cat}\n{feature}',pdf,args.output/(stem+'.png'))
                    binned[stem]={'edges':q[2].tolist(),'baseline':q[0].tolist(),'baseline_variance':q[1].tolist(),
                                  'gg':g[0].tolist(),'gg_variance':g[1].tolist(),'gg_fraction_inclusive':fraction}
                    for ch in (*CHANNELS,'combined'):
                        q,g=qq[ch][feature],gg[ch][feature]
                        for threshold in [0.,.8,.9,.97,.99]:
                            # A bin contributes only when its lower edge is >= cut.
                            mask=q[2][:-1] >= threshold-1e-7
                            m=metric(q,g,fraction,mask)
                            total=metric(q,g,fraction,np.ones(len(q[0]),dtype=bool))
                            m['shape_ratio']=(g[0][mask].sum()/g[0].sum())/(q[0][mask].sum()/q[0].sum()) if g[0].sum()>0 and q[0][mask].sum()>0 else None
                            m['mixture_shape_ratio']=m['ratio']/total['ratio'] if m['ratio'] is not None and total['ratio'] is not None else None
                            # Fixed-total decomposition: changing sigma_gg changes
                            # the correction (R-1) linearly, including qq subtraction.
                            m['ratio_ggZH_NLO']=1+(m['ratio']-1)*(.1184/.13095) if 'ZH' in label and m['ratio'] is not None else None
                            m['ratio_ggZH_YR4']=1+(m['ratio']-1)*(.1227/.13095) if 'ZH' in label and m['ratio'] is not None else None
                            rows.append(dict(process=label,category=cat,feature=feature,channel=ch,cut=threshold,
                                gg_fraction_inclusive=fraction,**m))
                missing=set(features)-common
                if missing:failures.append(f'{label}/{cat}: absent features {sorted(missing)}')
                print(label,cat,'features',len(common),flush=True)
            except (FileNotFoundError,ValueError,KeyError) as e:
                failures.append(f'{label}/{cat}: {e}');print(failures[-1],flush=True)
    if rows:
        with (args.output/'yields.csv').open('w') as f:
            writer=csv.DictWriter(f,fieldnames=list(rows[0]));writer.writeheader();writer.writerows(rows)
    (args.output/'binned.json').write_text(json.dumps(binned))
    with uproot.recreate(args.output/'normalized_templates.root') as output:
        for stem,b in binned.items():
            q=np.array(b['baseline']);qvar=np.array(b['baseline_variance'])
            g=np.array(b['gg']);gvar=np.array(b['gg_variance']);f=b['gg_fraction_inclusive']
            for name,values,variances in [('baseline',q,qvar),('qq_only',(1-f)*q,(1-f)**2*qvar),
                                          ('gg',g,gvar),('explicit',(1-f)*q+g,(1-f)**2*qvar+gvar)]:
                h=hist.Hist(hist.axis.Variable(b['edges']),storage=hist.storage.Weight())
                h.view().value=values;h.view().variance=variances
                output[f'{stem}/{name}']=h
    (args.output/'provenance.json').write_text(json.dumps(dict(lumi_pb=LUMI,cross_sections=XS,
        inputs=sorted(inputs),unavailable=failures),indent=2))
    print('Output:',args.output,'rows:',len(rows),'unavailable:',len(failures),flush=True)


if __name__=='__main__':main()
