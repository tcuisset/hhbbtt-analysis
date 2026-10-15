import math
import numpy as np
import hist
import mplhep as hep
import matplotlib.pyplot as plt
import matplotlib.ticker
plt.style.use(hep.style.CMS)




def debug_plot(S,B, bkgs, mass, significance_step1=True, show_sOverB_step1=False, show_significance_rebinned=True, show_running_significance=False, show_stat_uncert_B=True, show_stat_uncert_S=True, show_stat_uncert_bkgs=False, xaxis_power=5, rebin=None, rebin_kwargs=None):
    fig, ax = plt.subplots(figsize=(25, 10))
    # years, lumis = ["2018", "2017", "2016", "2016_HIPM"], [59741, 41529, 16800, 19500]
    def twinx_hidden():
        new_ax = ax.twinx()
        new_ax.get_yaxis().set_ticks([])
        return new_ax

    # for year, lumi in zip(years, lumis):

    reb, decisions = rebin_significance_v2(S, B, bkgs, debug=True, **rebin_kwargs) # bounds, include 0 and last bin
    rebin = hist.rebin(groups=np.diff(reb))
    print(f"#={len(reb)} ", reb, [S.axes[0].bin(x)[0] for x in reb])
    for i, x in enumerate(reb): plt.axvline(S.axes[0].bin(x)[0], color="black", ls="--", label="Binning decisions" if i==0 else None)
    for i, x in enumerate(decisions["removed_bounds_step2"]): plt.axvline(S.axes[0].bin(x)[0], color="orange", ls="--", lw=1, label="Merged boundary (no sign. impact)" if i==0 else None)
    

    if significance_step1: twinx_hidden().errorbar(decisions["significance_step1_midx"], decisions["significance_step1"], yerr=decisions["significance_error_step1"], fmt="o--", lw=1, label="Pre-merge sign.", color="red")
    if show_sOverB_step1: twinx_hidden().errorbar(decisions["significance_step1_midx"], np.array(decisions["sOverB_step1"]), yerr=np.array(decisions["sOverB_error_step1"]), fmt="o--", lw=1, label="Pre-merge S/B", color="orange")
    

    Sr,Br, bkgs_r = S[::rebin], B[::rebin], {k:val[::rebin] for k, val in bkgs.items()}
    print(Sr.axes[0].edges)
    if show_significance_rebinned: twinx_hidden().errorbar(Sr.axes[0].centers, compute_asimov_significance_batched(Sr.view(), Br.view(), sigma_B=sigma_B), yerr=compute_significance_uncertainty(Sr.view(), Br.view()), fmt="o-", label="Significance ", color="purple")
    #if show_running_significance: plt.plot(Sr.axes[0].centers, [significance(Sr[i::hist.sum].value, Br[i::hist.sum].value) for i in range(0, Sr.axes[0].size,)], "o-", label="Running significance ")


    # plotting background stat uncertainties
    ax_statUncert = ax.twinx()
    kwargs = dict(ls="--")
    if show_stat_uncert_B: ax_statUncert.plot(Sr.axes[0].centers, np.sqrt(Br.variances())/Br.values(), label="Stat uncert. B", **kwargs)
    if show_stat_uncert_S: ax_statUncert.plot(Sr.axes[0].centers, np.sqrt(Sr.variances())/Sr.values(), label="Stat uncert. S", **kwargs)
    if show_stat_uncert_bkgs:
        ax_statUncert.plot(Sr.axes[0].centers, np.sqrt(bkgs_r["dy"].variances())/bkgs_r["dy"].values(), label="Stat uncert. DY", **kwargs)
        ax_statUncert.plot(Sr.axes[0].centers, np.sqrt(bkgs_r["tt"].variances())/bkgs_r["tt"].values(), label="Stat uncert. ttbar", **kwargs)
    ax_statUncert.set_ylabel("Stat uncertainty")
    

    fig.legend(loc="upper left")

    # plt.ylim(0.01, 5.)
    # plt.yscale("log")
    # plt.xlim(0.9, 1.)
    # plt.xscale("log")
    
    plt.xscale("function", functions=(
        (lambda x: 1 - (1.00000001 - x)**(1./xaxis_power)),
        (lambda x:1 - (1.00000001 - x)**xaxis_power),))
    ax.set_xlim(right=S.axes[0].edges[reb[-2]]+0.75*(S.axes[0].edges[reb[-1]]-S.axes[0].edges[reb[-2]]))
    # plt.xlim(0.95, 0.999)

    # plt.gca().xaxis.set_major_locator(matplotlib.ticker.MultipleLocator(0.01))
    # plt.gca().xaxis.set_minor_locator(matplotlib.ticker.MultipleLocator(0.001))
    plt.gca().xaxis.set_major_locator(matplotlib.ticker.MaxNLocator(nbins=20))
    plt.gca().xaxis.set_major_formatter(matplotlib.ticker.ScalarFormatter())
    plt.gca().ticklabel_format(useOffset=False)

    # plt.grid(which="major", axis="x")
    ax2 = twinx_hidden()
    def norm_h(h):
        return h/h[::hist.sum].value
        return h[::rebin]/h[400::hist.sum].value
    hep.histplot([norm_h(S), norm_h(B)], yerr=False, ax=ax2, color=["red", "blue"], binwnorm=1.)
    # ax2.set_ylim(top=max(np.max(S[::rebin].values()*(1./S[400::hist.sum].value)), np.max(B[400::rebin].values()*(1./B[400::hist.sum].value))))
    # ax2.set_ylim(top=100)

    # ib = 499
    # while ib > 450:
    #     ax.text(S.axes[0].centers[ib], 0.5, f"[B]={rel_stat_uncert(B[ib]):.1f}\n[S]={rel_stat_uncert(S[ib]):.1f}\nDY={rel_stat_uncert(bkgs['dy'][ib]):.1f}\nTT={rel_stat_uncert(bkgs['tt'][ib]):.1f}", fontsize=8, ha="center")
    #     if "resolved" in category:
    #         ib -= 10
    #     else:
    #         if ib > 480: ib -= 1
    #         else: ib -= 5

    # for ib, x in enumerate(Sr.axes[0].centers):
    #     ax.text(x, np.max(compute_asimov_significance_batched(Sr.values(), Br.values(), sigma_B=sigma_B))/2., f"[B]={rel_stat_uncert(Br[ib]):.1f}\n[S]={rel_stat_uncert(Sr[ib]):.1f}\nDY={rel_stat_uncert(bkgs_r['dy'][ib]):.1f}\nTT={rel_stat_uncert(bkgs_r['tt'][ib]):.1f}", fontsize=8, ha="center")
