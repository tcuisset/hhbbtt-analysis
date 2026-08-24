import ROOT
ROOT.gROOT.SetBatch(True) # important otherwise error messages when in screen session and X11 connection is lost
import re, os, cppyy, pathlib, concurrent.futures
from tqdm.auto import tqdm

category = "*"
config = "bul_2018_ZZ_v12"
# config = "bul_2016_HIPM_ZbbHtt_v12"
config = "bul_2018_ZttHbb_v12"
prod_original = "prod_250315"

task = "JoinDNNInference"
prod_skim = "prod_250315_DNN0417" 

# task = "PreprocessRDF"
# prod_skim = "prod_250315_skim4"

task = "MergeCategorization"
prod_skim = "prod_250315_DNN0417" 
category = "cat_ZZ_EC90_CR_resolved_b"
# ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau
category = "cat_"+"ZttHbb_OC90_resolved_1b_HPSTau"
dry_run = False

for dataset_base_dir in pathlib.Path(f"/grid_mnt/data__data.polcms/cms/cuisset/cmt/{task}/{config}/").glob(f"*/{category}"):
    dataset_dir = dataset_base_dir / prod_skim
    #print(dataset_dir)
    if dataset_dir.is_symlink(): continue
    if not dataset_dir.is_dir(): continue
    if dataset_base_dir.parent.name.startswith("data_"): continue

    test_f_path = dataset_dir / "data_0.root"#list(dataset_dir.iterdir())[0]
    #print(test_f_path)
    f = ROOT.TFile.Open(str(test_f_path))
    evts = f.Get("Events")
    branch_list = evts.GetListOfBranches() if evts else []
    if not f.Get("sum_genw"):
        f.Close()
        print("NO sum_genw : rename " + str(dataset_base_dir))
        if not dry_run:
            dataset_dir.rename(dataset_dir.parent / (prod_skim + "_bak_no_sumgenw5"))
    elif evts and branch_list.GetEntries() > 0 and not "LHEPdfWeight" in {b.GetName() for b in branch_list}:
        f.Close()
        print("NO LHEPdfWeight : rename " + str(dataset_base_dir))
        if not dry_run:
            dataset_dir.rename(dataset_dir.parent / (prod_skim + "_bak_no_sumgenw5"))
    else:
        f.Close()
        print("norename " + dataset_dir.parent.parent.name)


"""
rm -r /grid_mnt/data__data.polcms/cms/cuisset/cmt/PreprocessRDF/bul_2018_ZZ_v12/*/*/prod_250315_skim4_bak_no_sumgenw*
rm -r /grid_mnt/data__data.polcms/cms/cuisset/cmt/PreprocessRDF/bul_2017_ZZ_v12/*/*/prod_250315_skim4_bak_no_sumgenw*
rm -r /grid_mnt/data__data.polcms/cms/cuisset/cmt/PreprocessRDF/bul_2016_ZZ_v12/*/*/prod_250315_skim4_bak_no_sumgenw*
rm -r /grid_mnt/data__data.polcms/cms/cuisset/cmt/PreprocessRDF/bul_2016_HIPM_ZZ_v12/*/*/prod_250315_skim4_bak_no_sumgenw*
"""