import ROOT
from tqdm.auto import tqdm




for i in tqdm(range(20)):
    output = ROOT.TFile.Open(f"/grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/framework/studies/systematics/test_histo_RDF_{i}.root", "RECREATE")
    for syst in ["central", "up", "down"]:
        if syst == "central":
            syst_filename = ""
            btag_branch = "bTagweightReshape_smeared"
        elif syst == "up":
            syst_filename = "_jec_5_up"
            btag_branch = "bTagweightReshape_smeared_EC2_up"
        elif syst == "down":
            syst_filename = "_jec_5_down"
            btag_branch = "bTagweightReshape_smeared_EC2_down"
        else: raise ValueError(syst)
        df = ROOT.RDataFrame("Events", f"/grid_mnt/data__data.polcms/cms/cuisset/cmt/MergeCategorization/bul_2016_ZZ_v12/tt_sl/cat_ZZ_EC90_resolved_2b_HPSTau/prod_250516_fixEC/data{syst_filename}_{i}.root")
         
        df = df.Define("weight", f"genWeightFixed*puWeight*trigSF*idAndIsoAndFakeSF*L1PreFiringWeight_Nom*PUjetID_SF*{btag_branch}")
        h = df.Histo1D((f"LHE_HT{syst_filename}", f"LHE_HT{syst_filename}_{i}", 100, 0, 1000), "LHE_HT", "weight")
        print(f"/grid_mnt/data__data.polcms/cms/cuisset/cmt/MergeCategorization/bul_2016_ZZ_v12/tt_sl/cat_ZZ_EC90_resolved_2b_HPSTau/prod_250516_fixEC/data{syst_filename}_{i}.root")
        print(df.Count().GetValue())
        output.WriteObject(h.GetValue(), f"LHE_HT{syst_filename}")
    
    output.Close()


        

