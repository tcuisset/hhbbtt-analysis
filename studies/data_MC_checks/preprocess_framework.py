
import uproot
import awkward as ak
import numpy as np
import hist
import matplotlib
import matplotlib.pyplot as plt
import mplhep as hep
plt.style.use(hep.style.CMS)
from collections import defaultdict
import matplotlib.ticker as mtick
import cycler
import hist.plot, hist.intervals
import math, itertools, functools, glob, json, os
import vector
vector.register_awkward()

from utils import apply_weights, mapDataFeatToMC, try_load_from_cache, load_sumgenw




def apply_sel(ar):
    return ak.to_packed(ar[(ar.isOS==1)&(ar.isBoostedTau)]) # isBoostedTau is necessary for data filtering

def load_dataset(dataset_name, xs, lumi, year, cat_ver,  is_ttbar=False, nfiles=None):
    files = [ f for f in glob.glob(f"/grid_mnt/data__data.polcms/cms/cuisset/cmt/MergeCategorization/bul_{year}_ZZ_v12/{dataset_name}/{cat_ver}/data_*.root") if not "_up" in f and not "_down" in f]
    if nfiles: files = files[:nfiles]

    ar = uproot.concatenate([f+":Events" for f in files], filter_name=filter_branch)
    ar = apply_sel(ar)
    if xs is not None:
        norm=sum(load_sumgenw(f) for f in files)
    ar = compute_all(ar, norm=norm if xs is not None else None, xs=xs, lumi=lumi, is_ttbar=is_ttbar)
    return ar

def load_try_cache(dataset_name, cache_location, base_key, flush_cache=False, *args, **kwargs):
    return try_load_from_cache((base_key + "__" + dataset_name), cache_location, lambda:load_dataset(dataset_name, *args, **kwargs), flush_cache=flush_cache)

def filter_branch(b):
    if b.endswith("_up") or b.endswith("_down"): return False
    if b in ["L1PreFiringWeight_Dn", "L1PreFiringWeight_Up", "puWeightDown", "puWeightUp"] or b.startswith("trigSF_"): return False
    if "LHEReweight" in b or "LHEScale" in b or "LHEPdf" in b or "PSWeight" in b: return False
    if "fatjet_subJet" in b: return False # "boostedTau" in b or 
    return True

base_weights = ["genWeightFixed"]
corr_weights = ["puWeight", "trigSF",
            "idAndIsoAndFakeSF", "L1PreFiringWeight_Nom", "PUjetID_SF", "top_pt_weight"
              #"bTagweightReshape_smeared", # "DYstitchWeight", "pdfWeight", "scaleWeight",
            #"bTagweightReshapeExtrapFactor"
            ]

def compute_all_weights(ar, norm, xs, lumi, is_ttbar=False):
    ar["base_weight"] = apply_weights(ar, weights=base_weights)/norm.values()[0]*xs*lumi
    ar["corr_weight"] = apply_weights(ar, weights=[x for x in corr_weights if x!="top_pt_weight"or is_ttbar])
    ar["total_weight"] = ar["base_weight"]*ar["corr_weight"]

def make_record_4mom(ar, prefix):
    try:
        return ak.zip({suffix : ar[prefix+"_"+suffix] for suffix in ["pt", "eta", "phi", "mass"]}, with_name="Momentum4D")
    except ak.errors.FieldNotFoundError:
        return ak.zip({suffix : ar[mapDataFeatToMC(prefix+"_"+suffix)] for suffix in ["pt", "eta", "phi", "mass"]}, with_name="Momentum4D")
def make_all_records(ar):
    def make_one_record(ar_cur, prefix):
        return ak.with_field(ar_cur, make_record_4mom(ar, prefix), prefix)
    record_names = ["bjet1", "bjet2", "dau1", "dau2"]
    if any(f.startswith("LHEPart") for f in ar.fields):
        record_names.append("LHEPart")
    return functools.reduce(make_one_record, record_names, ar)
def compute_tops(ar):
    pair1, pair2 = ar.bjet1+ar.dau1, ar.bjet2+ar.dau2
    pair1_, pair2_ = ar.bjet1+ar.dau2, ar.bjet2+ar.dau1
    top_mass, k = 172, 1
    best_pair_is_first = np.abs(pair1.mass-top_mass)**k+np.abs(pair2.mass-top_mass)**k <= np.abs(pair1_.mass-top_mass)**k+np.abs(pair2_.mass-top_mass)**k
    return functools.reduce(lambda ar_cur, top: ak.with_field(ar_cur, top[0], top[1]), [
        (ak.where(best_pair_is_first, pair1, pair1_), "top1"), 
        (ak.where(best_pair_is_first, pair2, pair2_), "top2"),
        (ak.where(~best_pair_is_first, pair1, pair1_), "top1_badPair"),
        (ak.where(~best_pair_is_first, pair2, pair2_), "top2_badPair")], ar)
def select_top(ar): return ar.LHEPart[ar.LHEPart_pdgId == 5][:, 0]+ar.LHEPart[ar.LHEPart_pdgId == 24][:, 0]
def select_antitop(ar): return ar.LHEPart[ar.LHEPart_pdgId == -5][:, 0]+ar.LHEPart[ar.LHEPart_pdgId == -24][:, 0]
def make_LHE_top(ar):
    return ak.with_field(ak.with_field(ar, select_top(ar), "LHE_top"), select_antitop(ar), "LHE_antitop")
# applying NNLO-NLO weights from https://twiki.cern.ch/twiki/bin/view/CMS/TopPtReweighting#TOP_PAG_corrections_based_on_the
def top_SF(pt): return 0.103*np.exp(-0.0118*pt)-0.000134*pt+0.973
def top_pt_SF(ar):
    ar_ = make_LHE_top(ar)
    return ak.with_field(ar_, np.sqrt(top_SF(ar_.LHE_top.pt)*top_SF(ar_.LHE_antitop.pt)), "top_pt_weight")
def compute_all(ar, norm=None, xs=None, lumi=None, is_ttbar=False):
    ar_res = make_all_records(ar)
    ar_res = compute_tops(ar_res)
    if not (norm is None and xs is None):
        if is_ttbar: ar_res = top_pt_SF(ar_res)
        compute_all_weights(ar_res, norm, xs, lumi, is_ttbar=is_ttbar)
    return ar_res

