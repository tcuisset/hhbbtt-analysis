"""Generator-weighted bbtautau cutflow for the referee comparison.

Run after `source setup.sh`: python3 studies/signal_acceptance_efficiency.py
Writes numerical results and the input manifest to /tmp by default.
No cross sections, decay branching fractions, or detector scale factors enter.
"""
import argparse
import json
import math
from pathlib import Path

import numpy as np
import uproot

STORE = Path('/grid_mnt/data__data.polcms/cms/cuisset/cmt')
# UL DeepJet medium WPs; configuration loads the same correctionlib values.
YEARS = {'2018': (59741., .2783, .9172), '2017': (41529., .3040, .9105),
         '2016': (16800., .2489, .9137), '2016_HIPM': (19500., .2598, .9088)}
SAMPLES = {'HH': ('ZZ', 'ggf_sm'), 'ZZ': ('ZZ', 'zz_sl_signal'),
           'ZbbHtt': ('ZbbHtt', 'zh_zbb_htt_signal'),
           'ZttHbb': ('ZttHbb', 'zh_ztt_hbb_signal')}
CATEGORIES = ['resolved_2b_HPSTau', 'resolved_1b_HPSTau',
              'boosted_bb_HPSTau', 'boosted_bb_boostedTau']
BRANCHES = ['genWeight', 'pairType', 'isBoostedTau', 'isOS',
            'dau1_idDeepTau2017v2p1VSjet', 'dau2_idDeepTau2017v2p1VSjet',
            'dau1_rawIdDeepTauVSjet', 'dau2_rawIdDeepTauVSjet',
            'bjet1_JetIdx', 'bjet2_JetIdx', 'fatjet_JetIdx',
            'bjet1_btagDeepFlavB', 'bjet2_btagDeepFlavB', 'fatjet_pnet',
            'fatjet_msoftdrop', 'Xtt_svfit_mass']
for jet in ['bjet1', 'bjet2']:
    BRANCHES += [f'{jet}_pt_smeared', f'{jet}_mass_smeared', f'{jet}_eta', f'{jet}_phi']


def files(path):
    result = sorted(path.glob('data_[0-9]*.root'))
    if not result:
        raise RuntimeError(f'No nominal files in {path}')
    return result


def jet_category(a, wp, pnet_wp):
    """Mirror HHJetsCategoryInterface::GetJetCategory, including veto category -2."""
    two = (a['bjet1_JetIdx'] >= 0) & (a['bjet2_JetIdx'] >= 0)
    both = two & (a['bjet1_btagDeepFlavB'] >= wp) & (a['bjet2_btagDeepFlavB'] >= wp)
    any_b = two & ((a['bjet1_btagDeepFlavB'] >= wp) | (a['bjet2_btagDeepFlavB'] >= wp))
    fat = a['fatjet_JetIdx'] >= 0
    fatcat = np.where(a['fatjet_pnet'] >= pnet_wp, 2, -2)
    hps = np.where(both, 0, np.where(fat, fatcat, np.where(any_b, 1, -1)))
    boosted = np.where(fat, fatcat, np.where(both, 0, np.where(any_b, 1, -1)))
    return np.where(a['isBoostedTau'], boosted, hps)


def bb_mass(a, cat):
    def four(j):
        pt, m = a[j + '_pt_smeared'].astype('d'), a[j + '_mass_smeared'].astype('d')
        valid = a[j + '_JetIdx'] >= 0
        eta = np.where(valid, a[j + '_eta'], 0.).astype('d')
        phi = np.where(valid, a[j + '_phi'], 0.).astype('d')
        px, py, pz = pt*np.cos(phi), pt*np.sin(phi), pt*np.sinh(eta)
        return np.sqrt(m*m + pt*pt + pz*pz), px, py, pz
    p, q = four('bjet1'), four('bjet2')
    e, px, py, pz = [x+y for x, y in zip(p, q)]
    mass = np.sqrt(np.maximum(0, e*e-px*px-py*py-pz*pz))
    # The ellipse uses softdrop (not the AK8 four-vector mass) for +/-2.
    return np.where(np.abs(cat) == 2, a['fatjet_msoftdrop'], mass)


def masks(a, sample, wp, pnet_wp):
    cat = jet_category(a, wp, pnet_wp)
    boosted = a['isBoostedTau'].astype(bool)
    two = (a['bjet1_JetIdx'] >= 0) & (a['bjet2_JetIdx'] >= 0)
    candidate = (a['pairType'] >= 0) & (a['pairType'] <= 2) & (two | (a['fatjet_JetIdx'] >= 0))
    mt, mb = a['Xtt_svfit_mass'], bb_mass(a, cat)
    ct, cb, wt, wb = {'HH': (125., 125., 120., 165.5),
                       'ZZ': (95., 85., 120., 165.5),
                       'ZbbHtt': (125., 85., 100., 131.),
                       'ZttHbb': (85., 115., 92., 130.)}[sample]
    ellipse = candidate & (((mt-ct)/wt)**2 + ((mb-cb)/wb)**2 < 1)
    orthogonal = np.ones(len(cat), dtype=bool)
    if sample == 'ZbbHtt':
        orthogonal = mb <= 1.33*mt-40
    elif sample == 'ZttHbb':
        orthogonal = mb > 1.33*mt-40
    iso1 = np.where(boosted, a['dau1_rawIdDeepTauVSjet'] >= .85,
                    a['dau1_idDeepTau2017v2p1VSjet'] >= 5)
    iso2 = np.where(boosted, a['dau2_rawIdDeepTauVSjet'] >= .85,
                    a['dau2_idDeepTau2017v2p1VSjet'] >= 5)
    os_iso = (a['isOS'] == 1) & iso2 & ((a['pairType'] != 2) | iso1)
    topology = ((~boosted) & (cat >= 0)) | (boosted & (cat == 2))
    final = ellipse & orthogonal & os_iso & topology
    out = {'candidate': candidate, 'ellipse': ellipse,
           'ellipse_orthogonal': ellipse & orthogonal, 'final': final,
           'candidate_os_iso': candidate & os_iso, 'ellipse_os_iso': ellipse & os_iso}
    for name, c, b in zip(CATEGORIES, [0, 1, 2, 2], [False, False, False, True]):
        out['final_' + name] = final & (cat == c) & (boosted == b)
    for channel, c in [('mutau', 0), ('etau', 1), ('tautau', 2)]:
        out['final_' + channel] = final & (a['pairType'] == c)
    return out


def summarize(paths, sample, wp, pnet_wp):
    den, den2, ngen = 0., 0., 0.
    sums = {}
    manifest = []
    for path in paths:
        with uproot.open(path) as f:
            # The files call this sum_genw, rather than gen_sumw.
            h = f['sum_genw']
            den += float(h.values()[0])
            den2 += float(h.variances()[0])
            ngen += float(h.member('fEntries'))
            manifest.append({'path': str(path), 'resolved': str(path.resolve()),
                             'entries': f['Events'].num_entries,
                             'sum_genw': float(h.values()[0])})
            for a in f['Events'].iterate(BRANCHES, library='np', step_size='50 MB'):
                w = a['genWeight'].astype('d')
                for stage, mask in masks(a, sample, wp, pnet_wp).items():
                    v = sums.setdefault(stage, {'sumw': 0., 'sumw2': 0., 'count': 0})
                    v['sumw'] += float(w[mask].sum())
                    v['sumw2'] += float(np.square(w[mask]).sum())
                    v['count'] += int(mask.sum())
    for v in sums.values():
        e = v['sumw']/den
        # Correlated weighted subset / total ratio (no binomial approximation).
        variance = ((1-2*e)*v['sumw2'] + e*e*den2)/(den*den)
        v.update(efficiency=e, stat_error=math.sqrt(max(0., variance)))
    return {'denominator': den, 'denominator_sumw2': den2,
            'generated_events': ngen, 'stages': sums, 'files': manifest}


def merged_final(paths, seen=None):
    den = den2 = sw = sw2 = 0.
    count = 0
    for path in paths:
        with uproot.open(path) as f:
            h = f['sum_genw']
            den += float(h.values()[0])
            den2 += float(h.variances()[0])
            a = f['Events'].arrays(['run', 'luminosityBlock', 'event', 'genWeight', 'pairType', 'isBoostedTau', 'isOS',
                'dau1_rawIdDeepTauVSjet', 'dau2_rawIdDeepTauVSjet',
                'dau1_idDeepTau2017v2p1VSjet', 'dau2_idDeepTau2017v2p1VSjet'], library='np')
            iso1 = np.where(a['isBoostedTau'], a['dau1_rawIdDeepTauVSjet'] >= .85,
                            a['dau1_idDeepTau2017v2p1VSjet'] >= 5)
            iso2 = np.where(a['isBoostedTau'], a['dau2_rawIdDeepTauVSjet'] >= .85,
                            a['dau2_idDeepTau2017v2p1VSjet'] >= 5)
            mask = (a['isOS'] == 1) & iso2 & ((a['pairType'] != 2) | iso1)
            mask &= (a['pairType'] >= 0) & (a['pairType'] <= 2)
            if seen is not None:
                keys = list(zip(a['run'][mask].tolist(), a['luminosityBlock'][mask].tolist(), a['event'][mask].tolist()))
                if len(set(keys)) != len(keys) or seen.intersection(keys):
                    raise RuntimeError(f'Overlapping final selected events: {path}')
                seen.update(keys)
            w = a['genWeight'][mask].astype('d')
            sw += float(w.sum())
            sw2 += float(np.square(w).sum())
            count += int(mask.sum())
    e = sw/den
    return {'sumw': sw, 'sumw2': sw2, 'count': count, 'denominator': den,
            'efficiency': e,
            'stat_error': math.sqrt(max(0., ((1-2*e)*sw2+e*e*den2)/den**2)),
            'files': [{'path': str(p), 'resolved': str(p.resolve())} for p in paths]}


def validate_and_update_final(results):
    """Validate recomputation against 250516, then take the latest category files.

    HH requires the custom Higgs-centred ellipse, so ZZ-filtered HH category
    files cannot supply its numerator. Its result remains the direct cutflow.
    """
    for year, samples in results['years'].items():
        for sample, row in samples.items():
            if sample == 'HH':
                continue
            cfg, dataset = SAMPLES[sample]
            prefix = 'ZZ_EC90' if sample == 'ZZ' else sample + '_OC90'
            root = STORE/'MergeCategorization'/f'bul_{year}_{cfg}_v12'/dataset
            previous_checks = row.get('merged_checks', {})
            row['merged_checks'] = {}
            row.setdefault('final_from_preprocess', dict(row['stages']['final']))
            seen = set()
            for category in CATEGORIES:
                base = root/f'cat_{prefix}_{category}'
                old_version = 'prod_250516_fixEC' if category.startswith('boosted') else 'prod_250516'
                old = merged_final(files(base/old_version))
                direct = previous_checks[category]['old'] if previous_checks else row['stages']['final_' + category]
                # Independent ROOT production vs numpy reconstruction.
                if old['count'] != direct['count'] or not np.isclose(old['sumw'], direct['sumw'], rtol=1.e-6, atol=1.e-5):
                    raise RuntimeError(f'Cutflow mismatch {year} {sample} {category}: merged={old}, direct={direct}')
                latest_version = ('prod_251029_systs_DNNretrained_v1'
                                  if category == 'boosted_bb_boostedTau' else old_version)
                latest = merged_final(files(base/latest_version), seen=seen)
                row['merged_checks'][category] = {'old': old, 'latest': latest}
                row['stages']['final_' + category] = latest
                print('Validated', year, sample, category, old['count'], 'latest', latest['count'], flush=True)
            row['stages']['final'] = {
                'efficiency': sum(row['stages']['final_' + c]['efficiency'] for c in CATEGORIES),
                # Categories are disjoint. All denominators are checked identical below.
            }
            den = row['denominator']
            latest_rows = [row['stages']['final_' + c] for c in CATEGORIES]
            if not all(np.isclose(v['denominator'], den, rtol=1.e-6) for v in latest_rows):
                raise RuntimeError(f'Inconsistent denominators {year} {sample}')
            sw, sw2 = sum(v['sumw'] for v in latest_rows), sum(v['sumw2'] for v in latest_rows)
            e = sw/den
            row['stages']['final'].update(sumw=sw, sumw2=sw2, count=sum(v['count'] for v in latest_rows),
                stat_error=math.sqrt(max(0., ((1-2*e)*sw2+e*e*row['denominator_sumw2'])/den**2)))
            # Channel totals above were computed from the original preprocessing;
            # keep their names explicit after updating the boosted-tau category.
            for channel in ['mutau', 'etau', 'tautau']:
                if 'final_' + channel in row['stages']:
                    row['stages']['final_original_' + channel] = row['stages'].pop('final_' + channel)


def add_zh_migration(results):
    for year, samples in results['years'].items():
        for sample in ['ZbbHtt', 'ZttHbb']:
            row = samples[sample]
            other = 'ZttHbb' if sample == 'ZbbHtt' else 'ZbbHtt'
            dataset = SAMPLES[sample][1]
            root = STORE/'MergeCategorization'/f'bul_{year}_{other}_v12'/dataset
            opposite_rows = []
            for category in CATEGORIES:
                version = ('prod_251029_systs_DNNretrained_v1' if category == 'boosted_bb_boostedTau'
                           else 'prod_250516_fixEC' if category.startswith('boosted') else 'prod_250516')
                opposite_rows.append(merged_final(files(root/f'cat_{other}_OC90_{category}'/version)))
            row['migration_to_other_ZH_regions'] = dict(zip(CATEGORIES, opposite_rows))
            # Confirm disjointness with event identities across both ZH hypotheses
            # and the mixed HPS / newer boosted-tau productions.
            seen = set()
            for v in ([row['stages']['final_' + c] for c in CATEGORIES] + opposite_rows):
                merged_final([Path(f['path']) for f in v['files']], seen=seen)
            den = row['denominator']
            if not all(np.isclose(v['denominator'], den, rtol=1.e-6) for v in opposite_rows):
                raise RuntimeError('Migration denominator mismatch')
            sw = sum(v['sumw'] for v in opposite_rows) + row['stages']['final']['sumw']
            sw2 = sum(v['sumw2'] for v in opposite_rows) + row['stages']['final']['sumw2']
            e = sw/den
            row['stages']['final_all_ZH_regions'] = {
                'sumw': sw, 'sumw2': sw2,
                'count': sum(v['count'] for v in opposite_rows) + row['stages']['final']['count'],
                'efficiency': e,
                'stat_error': math.sqrt(max(0., ((1-2*e)*sw2+e*e*row['denominator_sumw2'])/den**2))}
            print('ZH union', year, sample, e*100, flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, default=Path('/tmp/signal_acceptance_efficiency.json'))
    parser.add_argument('--years', nargs='+', default=list(YEARS))
    parser.add_argument('--reuse', action='store_true', help='Reuse existing preprocessing cutflow JSON, then validate and update final categories')
    args = parser.parse_args()
    results = {'definition': 'sum(genWeight passing stage)/sum(sum_genw); no detector SF',
               'hh_ellipse': {'center_tautau_bb_GeV': [125, 125], 'semiaxes_GeV': [120, 165.5]},
               'years': {}, 'combined': {}}
    if args.reuse:
        results = json.loads(args.output.read_text())
    for year in ([] if args.reuse else args.years):
        results['years'][year] = {}
        for sample, (cfg, dataset) in SAMPLES.items():
            path = STORE/'PreprocessRDF'/f'bul_{year}_{cfg}_v12'/dataset/'cat_base_selection'/'prod_250516'
            print('Reading', year, sample, path, flush=True)
            v = summarize(files(path), sample, YEARS[year][1], YEARS[year][2])
            results['years'][year][sample] = v
            print(year, sample, {s: round(v['stages'][s]['efficiency']*100, 5)
                                for s in ['candidate', 'ellipse', 'final']}, flush=True)
            args.output.write_text(json.dumps(results, indent=2)+'\n')
    validate_and_update_final(results)
    add_zh_migration(results)
    total_lumi = sum(YEARS[y][0] for y in args.years)
    for sample in SAMPLES:
        combined = {}
        for stage in results['years'][args.years[0]][sample]['stages']:
            eff, var = 0., 0.
            for year in args.years:
                fraction = YEARS[year][0]/total_lumi
                v = results['years'][year][sample]['stages'][stage]
                eff += fraction*v['efficiency']
                var += (fraction*v['stat_error'])**2
            combined[stage] = {'efficiency': eff, 'stat_error': math.sqrt(var)}
        results['combined'][sample] = combined
    results['luminosity_pb'] = {y: YEARS[y][0] for y in args.years}
    args.output.write_text(json.dumps(results, indent=2)+'\n')
    print('Combined', json.dumps(results['combined'], indent=2), flush=True)


if __name__ == '__main__':
    main()
