import numpy as np
import awkward as ak
import uproot
import pathlib, concurrent.futures



task = "PreprocessRDF"
use_Jet_HHbtag = True
category = "cat_base_selection"

configs = ["bul_2018_ZZ_v12"]
configs = ["bul_2017_ZZ_v12", "bul_2016_ZZ_v12", "bul_2016_HIPM_ZZ_v12"]
# config = "bul_2016_HIPM_ZbbHtt_v12"
#config = "bul_2018_ZttHbb_v12"
prod_original = "prod_250315"
prod_fix = "prod_250315_fixNaN" 

# task = "JoinDNNInference"
# prod_original = "prod_250315_DNN0417"
# prod_fix = "prod_250315_DNN0417_fixNaN" 
# category = "*"
# use_Jet_HHbtag = False



dry_run = False


def doOneFile(f_path, f_prod_fix):
    with uproot.open(str(f_path)) as f:
        ar = f["Events"].arrays(filter_name=["bjet1_HHbtag", "bjet2_HHbtag"] + (["Jet_HHbtag"] if use_Jet_HHbtag else []) , library="ak")
        if len(ar) == 0:
            good = True
            #print("empty "+ str(f_path))
        else:
            if "Jet_HHbtag" in ar.fields:
                count_nan = np.count_nonzero(ak.any(np.isnan(ar.Jet_HHbtag), axis=-1))
            else:
                count_nan = np.count_nonzero(np.isnan(ar.bjet1_HHbtag)|np.isnan(ar.bjet2_HHbtag))
            if count_nan > 0:
                #print(f"{str(f_path)} NaN fraction={count_nan/len(ar)*100}%")
                good = False
            else: good= True
        
        if good:
            rel_path = f"../{prod_original}/{f_path.name}"
            if dry_run:
                #print(f"Link {str(f_prod_fix)} to {rel_path}")
                pass
            else:
                f_prod_fix.symlink_to(rel_path)
        return good

if __name__ == "__main__":
    from tqdm.auto import tqdm
    for config in configs:
        for dataset_base_dir in (pbar:=tqdm(list(pathlib.Path(f"/grid_mnt/data__data.polcms/cms/cuisset/cmt/{task}/{config}/").glob(f"*/{category}")))):
            pbar.set_description(dataset_base_dir.parent.name)
            dataset_orig_dir = dataset_base_dir / prod_original
            dataset_fixed_dir = dataset_base_dir / prod_fix
            #print(dataset_dir)
            #if dataset_fixed_dir.is_symlink(): continue
            #if not dataset_fixed_dir.is_dir(): continue
            #if dataset_base_dir.parent.name.startswith("data_"): continue
            if not dataset_orig_dir.is_dir(): continue

            dataset_fixed_dir.mkdir(exist_ok=True)

            bad_count = 0
            futures = []
            all_files = list(dataset_orig_dir.glob("*.root"))
            with concurrent.futures.ProcessPoolExecutor(max_workers=30) as exc:
                for f_path in all_files:

                    f_prod_fix = f_path.parent.parent / prod_fix / f_path.name
                    if f_prod_fix.is_file(): continue

                    futures.append(exc.submit(doOneFile, f_path, f_prod_fix))
                    
                success = True
                for res in tqdm(concurrent.futures.as_completed(futures), total=len(futures), leave=False):
                    try:
                        if not res.result():
                            bad_count += 1
                    except Exception as e:
                        print(e)
                        success = False
            print(f"Discarded {bad_count} out of {len(all_files)}")



