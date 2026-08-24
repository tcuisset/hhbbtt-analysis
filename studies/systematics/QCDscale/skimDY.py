import ROOT
ROOT.EnableImplicitMT(3)
df = ROOT.RDataFrame("Events", "root://eos.grif.fr///eos/grif/cms/llr/store/user/tcuisset/boostedTaus/2018_MC/DYJetsToLL_M-50-amcatnloFXFX/nano_*.root")
ROOT.RDF.Experimental.AddProgressBar(df)
df.Snapshot("Events", "/grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/framework/studies/weights/dy_inclusive_fullSkim_v2.root", 
    ["LHEReweightingWeight", "LHEScaleWeight", "LHEWeight_originalXWGTUP", "nJet", "genWeight"] 
    + [b for b in df.GetColumnNames() if b.startswith("LHE_") or b.startswith("LHEPart")] + ["nLHEPart"]
    + [b for b in df.GetColumnNames() if b.startswith("GenJet") or b.startswith("GenDressedLepton")] + ["nGenJet", "nGenDressedLepton"]
)