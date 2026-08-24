# python3 skim_preprocess.py
import ROOT
ROOT.gROOT.SetBatch(True) # important otherwise error messages when in screen session and X11 connection is lost
import re, os, cppyy, pathlib, concurrent.futures
from tqdm.auto import tqdm

# config = "bul_2018_ZZ_v12"
# config = "bul_2018_ZbbHtt_v12"
configs = ["bul_2017_ZZ_v12", "bul_2016_ZZ_v12", "bul_2016_HIPM_ZZ_v12"]
configs = ["bul_2018_ZbbHtt_v12", "bul_2017_ZbbHtt_v12", "bul_2016_ZbbHtt_v12", "bul_2016_HIPM_ZbbHtt_v12"]
configs = ["bul_2016_ZbbHtt_v12"]
#config = "bul_2018_ZttHbb_v12"
dataset = "*"
prod_original = "prod_250315"
prod_skim = "prod_250315_skim5"
dry_run = False

skip_existing_output_dirs = False

configs = ["bul_2018_ZZ_v12"]
reprocess_mode = True
""" special mode for nan reprocessing. reproc_nan.py creates a new prod folder (not skimmed) symlinking files not to reprocess.
Then skim_preprocess will look if the new prod file is a symlink, in which case it will symlink it to the old skim. Otherwise it will reskim it"""
prod_original = "prod_250315_fixNaN"
prod_skim = "prod_250315_fixNaN_skim5"
skim_suffix = "_skim5"


def branches_keep_status(branchNames, keep_and_drop_file):
    comment = re.compile(r"#.*")
    ops = []
    with open(keep_and_drop_file) as f:
        lines = f.readlines()
        for line in lines:
            line = line.strip()
            if len(line) == 0 or line[0] == '#':
                continue
            line = re.sub(comment, "", line)
            while line[-1] == "\\":
                line = line[:-1] + " " + f.next().strip()
                line = re.sub(comment, "", line)
            try:
                (op, sel) = line.split()
                # make magic replacements 
                if op == "keep":
                    ops.append((sel, 1))
                elif op == "drop":
                    ops.append((sel, 0))
                else:
                    raise ValueError("Error in file %s, line '%s': "% (keep_and_drop_file, line)
                        + ": it's not (keep|drop) "
                    )
            except ValueError as e:
                raise ValueError("Error in file %s, line '%s': " % (keep_and_drop_file, line)
                    + "it's not a keep or drop pattern"
                )

    branchStatus = [1 for branchName in branchNames]
    for pattern, stat in ops:
        for ib, b in enumerate(branchNames):
            # if re.match(pattern, str(b)):
            if re.fullmatch(pattern, str(b)) is not None:
                branchStatus[ib] = stat

    return [branchName for (branchName, branchStatus) in zip(branchNames, branchStatus)
        if branchStatus == 1]

# a bit tricky with multiprocessing. This way works
ROOT.gROOT.ProcessLine(f".L {os.getenv('CMSSW_RELEASE_BASE')}/src/DataFormats/Math/interface/libminifloat.h")
def slim_file(input, output, isMC, keep_and_drop_file="/grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/framework9/config/keep_and_drop_file_skim_ultra.txt"):

    input_f = ROOT.TFile.Open(input)

    df = ROOT.RDataFrame(input_f["Events"])
    snap_opts = ROOT.RDF.RSnapshotOptions()
    snap_opts.fCompressionAlgorithm = ROOT.RCompressionSetting.EAlgorithm.kZSTD
    snap_opts.fCompressionLevel  = ROOT.RCompressionSetting.ELevel.kDefaultZSTD
    snap_opts.fMode = "UPDATE"
    branches_to_keep = branches_keep_status(df.GetColumnNames(), keep_and_drop_file)

    for b in branches_to_keep:
        if b.startswith("bTagweightReshape") or b.startswith("idAndIsoAndFakeSF") or b.startswith("Xtt_svfit") or b.startswith("MET_tes") or b.startswith("trigSF") or b in ["dau1_iso", "dau2_iso", "dau2_rawIdDeepTauVSjet"]:
            df = df.Redefine(b, f"MiniFloatConverter::reduceMantissaToNbitsRounding({b}, 10)")
        if b in ["bjet1_HHbtag", "bjet2_HHbtag"]:
            df = df.Redefine(b, f"MiniFloatConverter::reduceMantissaToNbitsRounding({b}, 8)")

    if isMC and not "bjet1_resolution" in df.GetColumnNames():
        for i in [1, 2]:
            df = df.Define(f"bjet{i}_resolution", f"MiniFloatConverter::reduceMantissaToNbitsRounding(bjet{i}_JetIdx >= 0 ? jet_pt_resolution.at(bjet{i}_JetIdx) : -99.f, 8)")
            branches_to_keep.append(f"bjet{i}_resolution")
    df.Snapshot("Events", output, branches_to_keep)

    
    output_f = ROOT.TFile.Open(output, "UPDATE")
    # print(list(x.GetName() for x in input_f.GetListOfKeys()))
    for aux_tree_name in ["LuminosityBlocks", "Runs"]:
        if aux_tree_name in input_f:
            aux_tree = input_f[aux_tree_name]
            if not aux_tree.CloneTree(-1, "fast"):
                raise RuntimeError(f"Could not copy {aux_tree_name} tree")
    #output_f.Write()
    for key in input_f.GetListOfKeys():
        klass = key.GetClassName()
        if klass.startswith("TH"):
            output_f.WriteObject(input_f.Get(key.GetName()), key.GetName())

    output_f.Write()
    output_f.Close()  


def do_one_file(f, out_tmp, out_final, isMC):
    
    slim_file(str(f), str(out_tmp), isMC=isMC)
    out_tmp.rename(out_tmp.parent / f.name)

def run_dataset(dataset):
    futures = []
    with concurrent.futures.ProcessPoolExecutor(max_workers=20) as exc:
        pathlib.Path(f"/grid_mnt/data__data.polcms/cms/cuisset/cmt/PreprocessRDF/{config}/{dataset}/cat_base_selection/{prod_skim}/").mkdir(exist_ok=True)
        for f in pathlib.Path(f"/grid_mnt/data__data.polcms/cms/cuisset/cmt/PreprocessRDF/{config}/{dataset}/cat_base_selection/{prod_original}/").iterdir():
            if not f.name.endswith(".root"): continue
            out_final = f.parent.parent / prod_skim / f.name
            out_tmp = f.parent.parent / prod_skim / (f.name + ".tmp")
            if out_final.exists():
                print("Skipping " + f.name)
                continue

            if reprocess_mode and f.is_symlink():
                # try to find the skim equivalent of that symlink
                original_dir = f.resolve().parent
                original_skim_file = original_dir.parent / (original_dir.name + skim_suffix) / f.name
                if original_skim_file.is_file():
                    if dry_run: print(f"Linking {out_final} to {pathlib.Path('..')/(original_dir.name + skim_suffix)/f.name}")
                    else:
                        out_final.symlink_to(pathlib.Path("..")/(original_dir.name + skim_suffix)/f.name)
                    continue
            if not dry_run:
                futures.append(exc.submit(do_one_file, f, out_tmp=out_tmp, out_final=out_final, isMC=not dataset.startswith("data_")))
            
        if dry_run: return True
        #print("wait futures", flush=True)
        success = True
        for res in tqdm(concurrent.futures.as_completed(futures), total=len(futures), leave=False):
            try:
                res.result()
            except Exception as e:
                print(e)
                success = False
        return success
        


if __name__ == "__main__":
    for config in configs:
        datasets_toSkim = []
        if dataset == "*":
            for dataset_base_dir in pathlib.Path(f"/grid_mnt/data__data.polcms/cms/cuisset/cmt/PreprocessRDF/{config}/").iterdir():
                dataset_dir = dataset_base_dir / "cat_base_selection" / prod_original
                if not dataset_dir.is_dir(): continue
                if (skip_existing_output_dirs and (dataset_dir.parent / prod_skim).exists()) or (dataset_dir.parent / prod_skim).is_symlink():
                    print("## Skipping already completed : " + dataset_base_dir.name)
                # if (dataset_dir.parent / prod_skim).is_symlink():
                #     print("## Skipping already completed : " + dataset_base_dir.name)
                else:
                    # FORCE MODE : 
                    # if (dataset_dir.parent / prod_skim).is_dir():
                    #     (dataset_dir.parent / prod_skim).rename(dataset_dir.parent / (prod_skim + "_bak_no_sumgenw3"))
                    if len(list(dataset_dir.glob("data_[0-9]*.root"))) > 3: # this will count only nominal not syst variation
                        # skim the dataset (large dataset)
                        datasets_toSkim.append(dataset_base_dir.name)
                    else:
                        # do not skim, just symlink
                        if not dry_run:
                            (dataset_dir.parent / prod_skim).symlink_to(prod_original, target_is_directory=True)
                        print("link "+str(dataset_base_dir))
            print(datasets_toSkim)
            for dataset_toSkim in (pbar:=tqdm(datasets_toSkim)):
                pbar.set_description(dataset_toSkim)
                run_dataset(dataset_toSkim)
        else:
            run_dataset(dataset)

