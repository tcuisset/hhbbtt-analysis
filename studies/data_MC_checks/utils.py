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

################################# CACHE SYSTEM

def save_to_cache(arr, key, cache_location):
    arr = ak.to_packed(arr) # to reduce size to maximum (useful if events have been masked/filtered)
    form, length, container = ak.to_buffers(arr)  # form: JSON schema, container: {name: np.ndarray}

    # write form + length
    os.makedirs(cache_location, exist_ok=True)
    with open(f"{cache_location}/{key}.form.json", "w") as f:
        json.dump({"form": form.to_json(), "length": length}, f)

    # write buffers (use .npy so you can np.memmap() them later)
    # do not use np.savez as that is not mmap compatible
    # alternative to use npz files, to avoid having a bunch of files in a directory : https://github.com/f0k/mmnpz
    os.makedirs(f"{cache_location}/{key}.buffers", exist_ok=True)
    for name, buf in container.items():
        np.save(f"{cache_location}/{key}.buffers/{name}.npy", buf, allow_pickle=False)

def load_from_cache(key, cache_location):
    with open(f"{cache_location}/{key}.form.json") as f:
        meta = json.load(f)
    form = ak.forms.from_json(meta["form"])
    length = meta["length"]

    # memory-map buffers back
    container2 = {}
    for fname in os.listdir(f"{cache_location}/{key}.buffers"):
        ak_key = os.path.splitext(fname)[0]
        container2[ak_key] = np.load(f"{cache_location}/{key}.buffers/{fname}", mmap_mode="r")

    return ak.from_buffers(form, length, container2)

def cache_exists(key, cache_location):
    return os.path.isfile(f"{cache_location}/{key}.form.json") and os.path.isdir(f"{cache_location}/{key}.buffers")


def try_load_from_cache(dataset_key, cache_location, do_load, flush_cache=False):
    if not flush_cache and cache_exists(dataset_key, cache_location):
        return load_from_cache(dataset_key, cache_location)
    else:
        print(f"No cache for {dataset_key}, loading....")
        ar = do_load()
        save_to_cache(ar, dataset_key, cache_location)
        return ar


################################# PROCESSING DATASETS

def load_sumgenw(f_path):
    with uproot.open(f_path) as f:
        return f["sum_genw"].to_hist()
def load_fEntries(f_path):
    with uproot.open(f_path) as f:
        return f["sum_genw"].member("fEntries")

def apply_weights(ar, weights):
    col = ar[weights[0]]
    for weight in weights[1:]:
        col = col*ar[weight]
    return col



def smear_trunc10(x, precision=8, rng=None):
    """
    Dequantize values whose mantissa was truncated to 10 bits by adding
    uniform noise within the implied quantization bin.

    "Undoes" NanoAOD precision effects
    see https://github.com/cms-sw/cmssw/blob/dd7156a9fb96a326c1eb535e6ffae699eca1e615/DataFormats/Math/interface/libminifloat.h#L11
    for nanoaod precision=10 (jet pt) setting smear_trunc10(precision=8) is needed (precision=7 smooths more)
    algo is not perfect (some stairs effect remaining)

    Parameters
    ----------
    x : np.ndarray (float32/float64)
        Truncated values.
    rng : np.random.Generator or None
        Optional RNG for reproducibility.

    Returns
    -------
    np.ndarray
        Smoothed/dequantized values.
    """
    if rng is None:
        rng = np.random.default_rng()
    x = np.asarray(x)

    # Decompose x = m * 2**e, with m in [0.5, 1) for normalized numbers
    m, exp = np.frexp(x)
    # Grid spacing after 10-bit mantissa
    delta = np.exp2(exp - (precision+1)) # 2**(exp-precision-1)
    # Bin width from a 10-bit mantissa: q = 2**(e-10)
    #q = np.ldexp(np.ones_like(x, dtype=np.float64), exp - (precision-1)) # 1 * (2**(exp-precision+1))

    # For zeros (no defined exponent), just leave them alone
    delta = np.where(x == 0, 0.0, delta)

    # Draw uniform noise in the correct half-open interval depending on sign
    u = rng.random(x.shape)
    noise = (u - 0.5) * delta
    #noise = np.where(x >= 0, u * delta, -(u * delta))

    return x + noise

from math import frexp, ldexp
def roundbits(fval, nbits):
    """Return the floating-point value `fval` rounded to `nbits` bits
    in the significand."""
    significand, exponent = frexp(fval)
    scale = 2.0 ** nbits
    newsignificand = round(significand * scale) / scale
    return ldexp(newsignificand, exponent)

def mapDataFeatToMC(feat, is_data=False):
    if is_data: return feat
    if (feat.startswith("bjet") or feat.startswith("Zbb_") or feat.startswith("fatjet_")) and (feat.endswith("mass") or feat.endswith("pt")): return feat+"_smeared"
    return feat



def convert_binning(h, rebin_factor=None, new_axis_type="integer"):
    """ Convert the binning of an input histogram, to replace a Variable binning to an Integer binning (makes all bins have equal width)
    Used to convert DNN histograms to equal-bin-width histograms before plotting
    """
    old_axis = h.axes[0]
    if new_axis_type == "integer":
        new_axis = hist.axis.Integer(0, len(old_axis.edges)-1, name=old_axis.name, label=old_axis.label)
    elif new_axis_type == "regular":
        new_axis = hist.axis.Regular((len(old_axis.edges)-1), 0., 1., name=old_axis.name, label=old_axis.label)
    else: raise ValueError(new_axis_type)
    new_h = hist.Hist(new_axis, storage=h.storage_type())
    try:
        new_h.view(True).value = h.view(True).value
        new_h.view(True).variance = h.view(True).variance
    except AttributeError:
        new_h.view(True)[:] = h.view(True)
    if rebin_factor:
        new_h = new_h[::hist.rebin(rebin_factor)]
    return new_h

def plot_base(axis, ar_data, ars_bkg, ars_signal=None, filter=None, filter_data=None,  get_feature=None, get_feature_data=None, smear_precision_effect=False, get_weight=lambda ar:ar.total_weight,
         equal_bin_width=False, flat_bkg=False, logy=True,hist_kwargs=dict(),  signal_scaling=0.01, 
          subplot_ylim=(0., 2.), figsize=(16, 5)):
    """
    Parameters : 
     - ars_bkg : {"ttbar DL":ar_tt_dl_reco, "ttbar SL":ar_tt_sl_reco, "ttbar FH":ar_tt_fh_reco, "DY":ar_dy_reco}
     - ars_signal : {2000: ar_signal_2000}
    """
    if get_feature is None:
        get_feature = lambda ar: ar[mapDataFeatToMC(axis.name)]
        get_feature_data = lambda ar: ar[(axis.name)]
    elif get_feature_data is None:
        get_feature_data = get_feature
    if filter is not None and filter_data is None: filter_data = filter
    feature=axis.name
    
    fig = plt.figure(figsize=figsize)
    grid = fig.add_gridspec(2, 1, hspace=0.05, height_ratios=[3, 1])

    main_ax:plt.Axes = fig.add_subplot(grid[0])
    subplot_ax:plt.Axes = fig.add_subplot(grid[1], sharex=main_ax)

    convert = convert_binning if equal_bin_width else lambda x:x
    smear_feat = smear_trunc10 if smear_precision_effect else lambda x:x
    def filter_ar(ar, is_data=False):
        #sel = (ar.pairType==pairType)
        sel = ak.broadcast_arrays(ar, True, depth_limit=1)[1]
        if filter is not None:
            sel = sel&((filter_data if is_data else filter)(ar))
        return sel
    
    if flat_bkg:
        cur_filter = filter_ar(ak.concatenate(list(ars_bkg.values())))
        try:
            bin_edges = np.quantile(get_feature(ak.concatenate(ars_bkg.values()))[cur_filter], np.linspace(0., 1., flat_bkg, endpoint=True), weights=np.abs(ak.concatenate(ars_bkg.values())["total_weight"][cur_filter]), method="inverted_cdf")
        except Exception as e:
            print("numpy version old, flat_bkg will not work properly")
            # raise e
            bin_edges = np.quantile(get_feature(ak.concatenate(ars_bkg.values()))[cur_filter], np.linspace(0., 1., flat_bkg, endpoint=True),) # weights need numpy >2  
        axis = hist.axis.Variable(bin_edges, name=axis.name)

    def make_h(ar):
        filter = filter_ar(ar)
        return convert(hist.Hist(axis, storage=hist.storage.Weight()).fill(smear_feat(get_feature(ar)[filter]), weight=get_weight(ar)[filter]))
    hist_kwargs |= dict() # flow="show"
    hist_kwargs.setdefault("binwnorm", 1. if type(axis).__name__ == "Variable" else None)



    # bkg
    histos_bkg = list(map(make_h, ars_bkg.values())) #[ make_h(ar_tt_dl), make_h(ar_tt_sl)]
    hep.histplot(histos_bkg, yerr=True, label=list(ars_bkg.keys()), ax=main_ax, stack=True, **hist_kwargs)
    h_total_bkg = sum(histos_bkg)

    # signal
    if ars_signal is not None:
        hep.histplot([make_h(ar)*signal_scaling for mass, ar in ars_signal.items()], label=[f"Signal {mass} GeV" for mass in ars_signal], ax=main_ax, yerr=False, ls="--", lw=1, **hist_kwargs)

    # data
    if ar_data is not None:
        h_data = convert(hist.Hist(axis).fill(smear_feat(get_feature_data(ar_data)[filter_ar(ar_data, is_data=True)])))
        hep.histplot(h_data, histtype="errorbar", label="data", ax=main_ax, color="black", **hist_kwargs)

        # ratio plot : data points (poisson uncertainty rescaled to MC expected)
        with np.errstate(divide="ignore", invalid="ignore"):
            ratio = h_data.values() / h_total_bkg.values()
            data_poisson_intervals = hist.intervals.poisson_interval(h_data.values())
            ratio_uncert = np.abs(data_poisson_intervals-h_data.values()) / np.abs(h_total_bkg.values()) # put abs in case negative weights
        subplot_ax.axhline(
            1., color="black", linestyle="dashed", linewidth=1.0
        )
        subplot_ax.errorbar(
            x=h_total_bkg.axes[0].centers,
            y=ratio,
            yerr=ratio_uncert,
            xerr=h_total_bkg.axes[0].widths/2.,
            color="black",
            marker="o",
            linestyle="none",
        )

    main_ax.xaxis.set_major_locator(matplotlib.ticker.MaxNLocator(nbins=20, steps=(1, 2, 4, 5, 10)))
    main_ax.set_ylabel("Events")
    main_ax.set_xlabel("")
    subplot_ax.set_xlabel(feature)
    subplot_ax.set_ylabel("Data/MC", size=20)
    plt.setp(main_ax.get_xticklabels(), visible=False)
    subplot_ax.grid(axis="y", which="both")
    #hep.cms.label(year=year, data=False, label="Preliminary", ax=main_ax, fontsize=25,) # "Simulation Preliminary", fontsize=25,
    #main_ax.text(0.95, 0.95, process_label_map.get(process, process), transform=main_ax.transAxes, ha="right", va="top")
    if logy: main_ax.set_yscale("log")
    main_ax.legend(loc="best",) # title=f"{year} pairType={pairType}"
    subplot_ax.set_ylim(*subplot_ylim)

    return fig, main_ax, subplot_ax

def plot_subset_values_over_dist(ar_base, ar_ref, ar_subset, feats=None):
    """ plot DNN variables showing:
     - a "base" background as filled histo (typically inclusive)
     - a "ref" step histo (ex: high DNN score shape)
     - individual points from "subset", shown as scatter one by one
    """
    if feats is None:
        feats = [ 'hh_kinfit_chi2','hh_kinfit_m','sv_mass','dR_l1_l2_x_sv_pT','l_1_mt','l_2_pT','dR_l1_l2','dphi_sv_met','h_bb_mass','b_2_hhbtag','diH_mass_sv','dphi_hbb_sv','h_bb_pT','dR_l1_l2_boosted_htt_met','l_1_pT','b_1_pT','phi','costheta_l2_httmet','b_1_cvsb','b_1_cvsl',
            #'boosted_bb',
            #'boostedTau',#'channel',#'is_vbf',
            'jet_1_quality','jet_2_quality',
            #'year',#'category','category_DNN',
            ]
    fig, axs = plt.subplots(3, len(feats)//3, figsize=(8*len(feats)//3, 3*8))#
    for feature, ax in zip(feats, axs.flatten()):
        if feature == "hh_kinfit_chi2": r=(0, 100)
        elif feature == "hh_kinfit_m": r=(0, 600)
        else: r=None
        _, bins, _ = ax.hist(ar_base[feature], bins="auto", density=True, alpha=0.5, range=r) # background base
        ax.hist(ar_ref[feature],histtype='step',  fill=False, color="red", lw=2, bins=bins, density=True, range=r) # step "ref" histogram
        y_annots = np.linspace(0.3, 0.7, len(ar_subset))
        ax.plot(ar_subset[feature], y_annots, "x", transform=matplotlib.transforms.blended_transform_factory(ax.transData, ax.transAxes), ) # subset points
        for i,( evt, y_annot) in enumerate(zip(ar_subset, y_annots)):
            ax.annotate(str(i), (evt[feature], y_annot), xycoords=matplotlib.transforms.blended_transform_factory(ax.transData, ax.transAxes), fontsize=10, xytext=(1.5, 1.5), textcoords='offset points')
        ax.set_xlabel(feature)
    return fig