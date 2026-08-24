from pathlib import Path
from statistics import median
import ROOT
import concurrent.futures
from tqdm.auto import tqdm

config = "bul_2018_ZZ_v12"
task = "MergeCategorization"
systs = "jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution".split(",")
prod = "prod_250315_DNN0417"
#prod_fix = "prod_250315_DNN0417_fixMergeCat"
prod_fix = prod

prod_fix = "prod_250516"
# task = "JoinDNNInference"


categories = ["cat_ZZ_EC90_resolved_1b_HPSTau", "cat_ZZ_EC90_resolved_2b_HPSTau", "cat_ZZ_EC90_boosted_bb_HPSTau", "cat_ZZ_EC90_boosted_bb_boostedTau"]

mode = "check" # fix or check or fix_fix
if mode == "check" or mode == "fix_fix" or mode == "check_fix": prod = prod_fix

def get_entries(p):
    with ROOT.TFile.Open(str(p)) as f:
        return f["Events"].GetEntriesFast()
#for category_p in Path(f"/grid_mnt/data__data.polcms/cms/cuisset/cmt/MergeCategorization/bul_2018_ZZ_v12/tt_sl/").glob("cat_ZZ_EC90_*/prod_250315_DNN0417"):
def study_category(category_p):
    i = 0
    category_p = Path(category_p)
    bad = []
    while True:
        
        f_path = category_p / f"data_{i}.root"
        if not f_path.is_file(): break
        entries = {"central": get_entries(f_path)}
        for syst in systs:
            for dir in ["up", "down"]:
                entries[f"{syst}_{dir}"] = get_entries(category_p / f"data_{syst}_{dir}_{i}.root")
        
        min_ent, max_ent = min(entries.values()), max(entries.values())

        if not (min_ent <= 3 and max_ent <= 6):
            bad_count = 0
            if min_ent == 0 or (max_ent-min_ent)/(min_ent) > (0.7 if min_ent <= 30 else 0.3) :
                median_ent = median(entries.values())
                for syst_dir, num_entries in entries.items():
                    if median_ent == 0 or abs(num_entries-median_ent)/median_ent > (0.4 if min_ent <= 30 else 0.3):
                        bad.append((i, syst_dir))
                        bad_count += 1
                ent_central = entries["central"]
                for syst in systs:
                    ent_up = entries[f"{syst}_up"]
                    ent_down = entries[f"{syst}_down"]
                    if (ent_up-ent_central)*(ent_down-ent_central) > 0 and (abs(ent_up-ent_central)/ent_central > 0.1 or abs(ent_down-ent_central)/ent_central > 0.1) : 
                        # variations same sign
                        bad.append((i, f"{syst}_up"))
                        bad.append((i, f"{syst}_down"))
                        bad_count += 2

                        
            if bad_count >= 1:
                print(f_path, entries)
        
        i+= 1
    print(f"checked {i} files")
    return list(set(bad))

def study_category_forFuture(category_p):
    return category_p, study_category(category_p)

with concurrent.futures.ProcessPoolExecutor(max_workers=10) as exc:
    futs = []
    j = 0
    for dataset_p in Path(f"/grid_mnt/data__data.polcms/cms/cuisset/cmt/{task}/{config}/").glob("*"):
        if dataset_p.name.startswith("data_"): continue
        # if dataset_p.name != "tt_sl": continue
        for category in categories:
            category_p = dataset_p / category / prod
            if not category_p.is_dir(): continue
            futs.append(exc.submit(study_category_forFuture, category_p))
            j+=1
            #if j>=10: break
    
    for fut in tqdm(concurrent.futures.as_completed(futs), total=len(futs), leave=False):
        try:
            category_p, res = fut.result()
            nice_name = category_p.parent.parent.name + " " + category_p.parent.name.removeprefix("cat_ZZ_EC90_")
            if len(res) == 0: 
                #tqdm.write(nice_name + " ok")
                #pass
                if mode == "fix" and not (category_p.parent / prod_fix).exists():
                    (category_p.parent / prod_fix).symlink_to(prod)
            else:
                tqdm.write(nice_name + " : " + str(res))
                if mode == "fix_fix":
                    assert not category_p.is_symlink()
                    for bugged_file_res in res:
                        i = bugged_file_res[0]
                        if bugged_file_res[1] == "central": suffix = ""
                        else: suffix = bugged_file_res[1] + "_"
                        f_bugged = (category_p / f"data_{suffix}{i}.root")
                        print(f_bugged)
                        assert not f_bugged.is_symlink()
                        f_bugged.unlink()

        except Exception as e:
            print(e)

