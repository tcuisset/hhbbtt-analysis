# Signal plots without any filter for efficiency studies & special plots
# uses PreprocessRDF category "base" (and not baseline) that has zero selections
# v2 fixes a bug in GenInfo
# v5 fixes bugs in jet cutflow

# --dataset-tags resSignal --dataset-names zz_sl_signal
--dataset-names zz_sl_signal,ggf_sm 
law run PreprocessRDFWrapper --version prod_260404_noFilter_v5 --category-name base --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names zz_sl_signal --dataset-tags resSignal --PreprocessRDF-modules-file modulesrdf_preprocAndCat \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_signal_studies --systematic-names central \
 --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 10  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=10,T3queue=short,WNTag=el9,request_memory=3G' \
 --workers 20 

 law run PreprocessRDFWrapper --version prod_260404_noFilter_v5 --category-name base --config-name bul_${YEAR}_ZbbHtt_v12 \
 --dataset-tags nonResSignal --PreprocessRDF-modules-file modulesrdf_preprocAndCat \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_signal_studies --systematic-names central \
 --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 10  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=10,T3queue=short,WNTag=el9,request_memory=3G' \
 --workers 20 


law run PreprocessRDF --version prod_260404_noFilter_v5 --category-name base --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-name zz_sl_signal --PreprocessRDF-modules-file modulesrdf_preprocAndCat \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_signal_studies 


# source /cvmfs/sft.cern.ch/lcg/app/releases/ROOT/6.36.10/x86_64-almalinux9.7-gcc115-opt/bin/thisroot.sh
source /cvmfs/sft.cern.ch/lcg/views/LCG_109/x86_64-el9-gcc15-opt/setup.sh

##################" Filtering on gen info only"
dataset = "zz_sl_signal"
dataset = "ggf_sm"
import ROOT, glob
chain = ROOT.TChain("Events")
for f in glob.glob(f"/data_CMS/cms/cuisset/cmt/PreprocessRDF/bul_2018_ZZ_v12/{dataset}/cat_base/prod_260404_noFilter_v2/data_*.root"): chain.Add(f)

chain.SetBranchStatus("*", 0)
# keep = ["nGenVisTau", "GenVisTau_*", ""]
all = [x.GetName() for x in chain.GetListOfBranches()]
keep = ["genWeight", "pairType", "jetCategory", "isBoostedTau", "isOS", "dau1_genPartFlav", "dau2_genPartFlav", 'nLHEPart', 'LHEPart_mass', 'LHEPart_pdgId', 'LHEPart_phi', 'LHEPart_eta', 'LHEPart_pt', 'LHEPart_spin', 'LHEPart_status']
for b in all: 
    if b.startswith("gen") and not "eight" in b and not "PartIdx" in b and not "_matches" in b: keep.append(b)

print(len(keep), keep)
for b in keep: chain.SetBranchStatus(b, 1)


out = ROOT.TFile(f"{dataset}_genSkim.root", "RECREATE")
new_tree = chain.CloneTree(-1, "fast")
new_tree.Write()
out.Close()



##################### Filtering for gen info resonant
import ROOT, glob
for mass in  [ 200,  250,  300, 350, 400, 450, 500, 550, # 210, 220, 230, 240, 260, 270, 280,  320,  360,
                600, 700, 800, 900, 1000, 1200,  1400, 1600, # 650 750 850
                1800,  2000,   2500,  3000, 3500, 4000, 4500, 5000]:
    chain = ROOT.TChain("Events")
    for f in glob.glob(f"/data_CMS/cms/cuisset/cmt/PreprocessRDF/bul_2018_ZZ_v12/GluGluToXToZZTo2B2Tau_M{mass}/cat_base/prod_260404_noFilter_v2/data_0.root"): chain.Add(f)
    chain.SetBranchStatus("*", 0)
    # keep = ["nGenVisTau", "GenVisTau_*", ""]
    all = [x.GetName() for x in chain.GetListOfBranches()]
    keep = ["genWeight", "pairType", "jetCategory", "isBoostedTau", "isOS", "dau1_genPartFlav", "dau2_genPartFlav", 'nLHEPart', 'LHEPart_mass', 'LHEPart_pdgId', 'LHEPart_phi', 'LHEPart_eta', 'LHEPart_pt', 'LHEPart_spin', 'LHEPart_status']
    for b in all: 
        if b.startswith("gen") and not "eight" in b and not "PartIdx" in b and not "_matches" in b: keep.append(b)
    print(len(keep), keep)
    for b in keep: chain.SetBranchStatus(b, 1)
    out = ROOT.TFile(f"GluGluToXToZZTo2B2Tau_M{mass}_genSkim.root", "RECREATE")
    new_tree = chain.CloneTree(-1, "fast")
    new_tree.Write()
    out.Close()


##################### Filtering for trigger studies
import ROOT, glob
for mass in  [ 200,  250,  300, 350, 400, 450, 500, 550, # 210, 220, 230, 240, 260, 270, 280,  320,  360,
                600, 700, 800, 900, 1000, 1200,  1400, 1600, # 650 750 850
                1800,  2000,   2500,  3000, 3500, 4000, 4500, 5000]:
    chain = ROOT.TChain("Events")
    for f in glob.glob(f"/data_CMS/cms/cuisset/cmt/PreprocessRDF/bul_2018_ZZ_v12/GluGluToXToZZTo2B2Tau_M{mass}/cat_base/prod_260404_noFilter_v4/data_0.root"): chain.Add(f)
    chain.SetBranchStatus("*", 0)
    # keep = ["nGenVisTau", "GenVisTau_*", ""]
    all = [x.GetName() for x in chain.GetListOfBranches()]
    keep = ["genWeight", "genPairType", "genDau1_pt", "genDau2_pt", "genDau1_eta", "genDau2_eta", "gen_deltaR_tautau", "genXtautau_pt", "genXtautau_eta"]
    for b in all: 
        if b.startswith("HLT_"): keep.append(b)
    print(len(keep), keep)
    for b in keep: chain.SetBranchStatus(b, 1)
    out = ROOT.TFile(f"GluGluToXToZZTo2B2Tau_M{mass}_genTriggerSkim.root", "RECREATE")
    new_tree = chain.CloneTree(-1, "fast")
    new_tree.Write()
    out.Close()



##################### Filtering for cutflow studies
import ROOT, glob, copy
base_keep = ["genWeight", "genPairType", "genDau1_pt", "genDau2_pt", "genDau1_eta", "genDau2_eta", "gen_deltaR_daudau", "gen_deltaR_tautau", "genXtautau_pt", "genTau1_pt", "genTau2_pt",
    "genXbb_pt", "genXbb_eta", "gen_b1_pt", "gen_b1_eta", "gen_b2_pt", "gen_b2_eta", "gen_deltaR_bb", "gen_deltaR_XX",
    "GenJet_pt", "GenJet_eta", "GenJet_phi", "GenJet_mass", "GenJet_hadronFlavour",
    "HLT_PFMETNoMu120_PFMHTNoMu120_IDTight", "MET_pt", "METNoMu_KLUB_tes_electron_xycorr_pt",
    "pairType", "isBoostedTau", "jetCategory", "isOS", 
    "fatjet_pnet", "bjet1_btagDeepFlavB", "bjet2_btagDeepFlavB", "dau1_rawIdDeepTauVSjet", "dau2_rawIdDeepTauVSjet", "dau1_idDeepTau2017v2p1VSjet", "dau2_idDeepTau2017v2p1VSjet",
    "bjet1_hadronFlavour", "bjet2_hadronFlavour"]

for mass in  [ 200, 220, 250, 270,  300, 320, 350, 400, 450, 500, 550, # 210, 220, 230, 240, 260, 270, 280,  320,  360,
                600, 700, 800, 900, 1000, 1200,  1400, 1600, # 650 750 850
                1800,  2000,   2500,  3000, 3500, 4000, 4500, 5000]:
    chain = ROOT.TChain("Events")
    for f in glob.glob(f"/data_CMS/cms/cuisset/cmt/PreprocessRDF/bul_2018_ZZ_v12/GluGluToXToZZTo2B2Tau_M{mass}/cat_base/prod_260404_noFilter_v5/data_*.root"): chain.Add(f)
    chain.SetBranchStatus("*", 0)
    keep = copy.copy(base_keep)
    for b in [x.GetName() for x in chain.GetListOfBranches()]: 
        if b.startswith("cutflow_"): keep.append(b)
    print(len(keep), keep)
    for b in keep: chain.SetBranchStatus(b, 1)
    out = ROOT.TFile(f"GluGluToXToZZTo2B2Tau_M{mass}_cutflowSkim.root", "RECREATE")
    new_tree = chain.CloneTree(-1, "fast")
    new_tree.Write()
    out.Close()

# SM ZZ
for (dataset_name, out_name) in [("bul_2018_ZZ_v12/zz_sl_signal", "ZZ_SM_signal"), ("bul_2018_ZbbHtt_v12/zh_zbb_htt_signal", "ZbbHtt_SM_signal"), ("bul_2018_ZbbHtt_v12/zh_ztt_hbb_signal", "ZttHbb_SM_signal"), ("bul_2018_ZZ_v12/ggf_sm", "HHbbtt_signal")]:
    chain = ROOT.TChain("Events")
    for f in glob.glob(f"/data_CMS/cms/cuisset/cmt/PreprocessRDF/{dataset_name}/cat_base/prod_260404_noFilter_v5/data_*.root"): chain.Add(f)
    chain.SetBranchStatus("*", 0)
    keep = copy.copy(base_keep)
    for b in [x.GetName() for x in chain.GetListOfBranches()]: 
        if b.startswith("cutflow_"): keep.append(b)
    print(len(keep), keep)
    for b in keep: chain.SetBranchStatus(b, 1)
    out = ROOT.TFile(f"{out_name}_cutflowSkim.root", "RECREATE")
    new_tree = chain.CloneTree(-1, "fast")
    new_tree.Write()
    out.Close()

##################### Filtering for tautau mass resolution studies

import ROOT, glob
for mass in  [ 200,  300, 400, 500, # 210, 220, 230, 240, 260, 270, 280,  320,  360,
                600, 800, 1000,  1400, 1600, # 650 750 850
                 2000,  3000, 4000, 5000]:
    chain = ROOT.TChain("Events")
    for f in glob.glob(f"/data_CMS/cms/cuisset/cmt/PreprocessRDF/bul_2018_ZZ_v12/GluGluToXToZZTo2B2Tau_M{mass}/cat_base/prod_260404_noFilter_v5/data_0.root"): chain.Add(f)
    chain.SetBranchStatus("*", 0)
    # keep = ["nGenVisTau", "GenVisTau_*", ""]
    all = [x.GetName() for x in chain.GetListOfBranches()]
    keep = ["genWeight",  "genPairType",  "pairType", "jetCategory", "isBoostedTau", "isOS", "dau1_genPartFlav", "dau2_genPartFlav", 'nLHEPart', 'LHEPart_mass', 'LHEPart_pdgId', 'LHEPart_phi', 'LHEPart_eta', 'LHEPart_pt', 'LHEPart_status',
        "Xtt_svfit_mass", "Ztt_mass", "Ztt_met_mass", "Zbb_mass_smeared",
        "gen_deltaR_daudau", "gen_deltaR_tautau",
        "genXtautau_pt", "genXtautau_mass", "genXtautau_eta", "genXtautau_phi", 
        "genDau1_pt", "genDau1_eta", "genDau1_phi", "genDau1_mass", "genDau2_pt", "genDau2_eta", "genDau2_phi", "genDau2_mass",
        "genTau1_pt", "genTau1_eta", "genTau1_phi", "genTau1_mass", "genTau2_pt", "genTau2_eta", "genTau2_phi", "genTau2_mass",
        "genXbb_pt", "genXbb_eta", "gen_b1_pt", "gen_b1_eta", "gen_b2_pt", "gen_b2_eta", "gen_deltaR_bb", "gen_deltaR_XX",
        # "GenJet_pt", "GenJet_eta", "GenJet_phi", "GenJet_mass", "GenJet_hadronFlavour",
        "MET_pt", "METNoMu_KLUB_tes_electron_xycorr_pt", "MET_phi", "METNoMu_KLUB_tes_electron_xycorr_phi", "GenMET_pt", "GenMET_phi",
        "fatjet_pnet", "bjet1_btagDeepFlavB", "bjet2_btagDeepFlavB", "dau1_rawIdDeepTauVSjet", "dau2_rawIdDeepTauVSjet", "dau1_idDeepTau2017v2p1VSjet", "dau2_idDeepTau2017v2p1VSjet",
        "bjet1_hadronFlavour", "bjet2_hadronFlavour"]
    # for b in all: 
    #     if b.startswith("gen") and not "eight" in b and not "PartIdx" in b and not "_matches" in b: keep.append(b)
    print(len(keep), keep)
    for b in keep: chain.SetBranchStatus(b, 1)
    out = ROOT.TFile(f"GluGluToXToZZTo2B2Tau_M{mass}_tautauMassSkim.root", "RECREATE")
    new_tree = chain.CloneTree(-1, "fast")
    new_tree.Write()
    out.Close()

