#!/usr/bin/env python3
"""Compare the reconstructed masses of the MX800, MY80/91/100 signals.

Run from framework9 after ``source setup.sh``. Only reads FeatureHistogram;
never starts law tasks. Produces PDF/PNG figures and a JSON input/yield manifest.
"""

import argparse
import json
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import mplhep as hep
import numpy as np
import uproot


CATEGORIES = {
    "resolved_1b_HPSTau": "Resolved, 1 b tag",
    "resolved_2b_HPSTau": "Resolved, 2 b tags",
    "boosted_bb_HPSTau": r"Boosted $b\bar{b}$, HPS $\tau$",
    "boosted_bb_boostedTau": r"Boosted $b\bar{b}$, boosted $\tau$",
}
FEATURES = {
    "ZZKinFit_mass": (r"$m_{YY}^{\mathrm{kin.fit}}$ [GeV]", "Kinematic fit"),
    "Zbb_mass": (r"$m_{b\bar{b}}$ [GeV]", r"$b\bar{b}$ system"),
    "Ztt_svfit_mass": (r"$m_{\tau\tau}^{\mathrm{SVfit}}$ [GeV]", r"$\tau\tau$ system"),
}
CHANNELS = ("etau", "mutau", "tautau")
MASSES = (80, 91, 100)
COLORS = ("#3f90da", "#e76300", "#832db6")
LINESTYLES = ("-", "--", ":")


def read_histogram(path, mass):
    key = f"histograms/ggXToYYbbtt_MX800_MY{mass}"
    with uproot.open(path) as root_file:
        histogram = root_file[key]
        values = histogram.values().astype(float)
        variances = histogram.variances()
        if variances is None:
            raise ValueError(f"Missing sumw2: {path}:{key}")
        variances = variances.astype(float)
        edges = histogram.axis().edges()
        flow = histogram.values(flow=True)[[0, -1]].astype(float)
    if not all(np.all(np.isfinite(x)) for x in (values, variances, edges, flow)):
        raise ValueError(f"Nonfinite histogram: {path}:{key}")
    return values, variances, edges, flow


def combine(histograms):
    edges = histograms[0][2]
    if not all(np.array_equal(edges, h[2]) for h in histograms):
        raise ValueError("Cannot combine histograms with different bin edges")
    return (sum(h[0] for h in histograms), sum(h[1] for h in histograms),
            edges.copy(), sum(h[3] for h in histograms))


def normalized_shape(histogram):
    values, variances, edges, _ = histogram
    total = values.sum()
    if total <= 0:
        raise ValueError("Shape normalization requires positive total weight")
    probabilities = values / total
    # Delta-method variance includes correlation with the measured normalization.
    normalized_variance = (variances * (1 - 2 * probabilities)
                           + probabilities**2 * variances.sum()) / total**2
    widths = np.diff(edges)
    return probabilities / widths, np.sqrt(np.maximum(normalized_variance, 0)) / widths


def draw_panel(ax, feature, histograms, legend=True):
    ymax, ymin = 0., 0.
    for mass, color, linestyle in zip(MASSES, COLORS, LINESTYLES):
        histogram = histograms[mass]
        values, errors = normalized_shape(histogram)
        edges = histogram[2]
        label = (r"$m_Y = 91$ GeV ($m_Z$ sample)" if mass == 91
                 else rf"$m_Y = {mass}$ GeV")
        hep.histplot(values, bins=edges, ax=ax, histtype="step", yerr=False,
                     color=color, linestyle=linestyle, linewidth=2.5, label=label)
        ax.fill_between(edges, np.r_[values-errors, (values-errors)[-1]],
                        np.r_[values+errors, (values+errors)[-1]],
                        step="post", color=color, alpha=0.12, linewidth=0)
        ymax = max(ymax, np.max(values+errors))
        ymin = min(ymin, np.min(values-errors))
    ax.set_xlim(histograms[80][2][[0, -1]])
    ax.set_ylim(min(0., 1.1*ymin), 1.5*ymax)
    ax.set_xlabel(FEATURES[feature][0])
    ax.set_ylabel("Unit-area density [1/GeV]")
    ax.tick_params(which="both", direction="in", top=True, right=True)
    if legend:
        ax.legend(loc="upper right", frameon=False, fontsize=13,
                  title=r"$m_X = 800$ GeV", title_fontsize=14)
    ax.text(0.035, 0.95, FEATURES[feature][1], transform=ax.transAxes,
            va="top", fontsize=14)


def save_figure(fig, directory, name):
    for extension in ("png", "pdf"):
        fig.savefig(directory / f"{name}.{extension}", dpi=180, bbox_inches="tight")
    plt.close(fig)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version", default="prod_260830c_catPlot")
    parser.add_argument("--input-base", type=Path, default=Path(
        "/grid_mnt/data__data.polcms/cms/cuisset/cmt/FeatureHistogram/bul_2018_ZZ_v12"))
    parser.add_argument("--output-dir", type=Path, default=Path(__file__).resolve().parent / "plots")
    args = parser.parse_args()
    args.output_dir.mkdir(parents=True, exist_ok=True)
    plt.style.use(hep.style.CMS)
    plt.rcParams.update({"font.size": 16, "axes.labelsize": 19,
                         "xtick.labelsize": 14, "ytick.labelsize": 14,
                         "pdf.fonttype": 42, "ps.fonttype": 42})

    manifest = {"version": args.version, "year": 2018, "MX_GeV": 800,
                "MY_GeV": list(MASSES), "regions": [c+"_os_iso" for c in CHANNELS],
                "normalization": "Sum weighted histograms first, then unit area within full stored axis; divide by bin width",
                "uncertainty": "MC statistical only, including normalization covariance (delta method)",
                "selection": "Existing ZZ EC90 categories; Z-mass hypothesis retained in the kinematic fit",
                "flows": "Excluded, not folded; recorded separately below",
                "inputs": [], "groups": {}}
    groups = {}
    for category in CATEGORIES:
        groups[category] = {}
        for feature in FEATURES:
            groups[category][feature] = {}
            for mass in MASSES:
                histograms = []
                for channel in CHANNELS:
                    path = (args.input_base / f"cat_ZZ_EC90_{category}" / args.version / "root"
                            / f"{feature}__{channel}_os_iso__pg_datacard_res_auto__qcd.root")
                    histograms.append(read_histogram(path, mass))
                    manifest["inputs"].append({"file": str(path),
                                               "key": f"histograms/ggXToYYbbtt_MX800_MY{mass}"})
                groups[category][feature][mass] = combine(histograms)
    groups["inclusive"] = {
        feature: {mass: combine([groups[c][feature][mass] for c in CATEGORIES])
                  for mass in MASSES} for feature in FEATURES}

    for group, features in groups.items():
        title = CATEGORIES.get(group, "All four categories")
        manifest["groups"][group] = {}
        for feature, histograms in features.items():
            manifest["groups"][group][feature] = {}
            for mass, histogram in histograms.items():
                values, variances, edges, flow = histogram
                density, _ = normalized_shape(histogram)
                area = float(np.dot(density, np.diff(edges)))
                if not np.isclose(area, 1.):
                    raise ValueError(f"Unit-area check failed: {group}/{feature}/{mass}")
                manifest["groups"][group][feature][mass] = {
                    "weighted_yield": float(values.sum()), "sumw2": float(variances.sum()),
                    "underflow": float(flow[0]), "overflow": float(flow[1]),
                    "normalized_area": area, "edges": edges.tolist(),
                    "density": density.tolist()}
            fig, ax = plt.subplots(figsize=(8.6, 7.6))
            draw_panel(ax, feature, histograms)
            hep.cms.label("", data=False, year="2018", com=13, ax=ax, fontsize=19)
            ax.text(0.035, 0.865, title, transform=ax.transAxes, va="top", fontsize=13)
            fig.text(0.14, 0.012, r"$e\tau_h + \mu\tau_h + \tau_h\tau_h$; OS isolated, ZZ EC90 selection",
                     fontsize=12)
            fig.text(0.14, -0.025, "Bands: MC statistical uncertainty", fontsize=11, color="0.35")
            save_figure(fig, args.output_dir, f"MX800_MY_comparison_{group}_{feature}")

        fig, axes = plt.subplots(1, 3, figsize=(19.5, 6.3))
        for ax, (feature, histograms) in zip(axes, features.items()):
            draw_panel(ax, feature, histograms)
        hep.cms.text("Simulation", ax=axes[0], fontsize=20)
        axes[-1].text(1, 1.015, "2018 (13 TeV)", transform=axes[-1].transAxes,
                      ha="right", fontsize=16)
        fig.subplots_adjust(wspace=0.29, bottom=0.19, top=0.86)
        fig.text(0.125, 0.035, title + r"  |  $e\tau_h + \mu\tau_h + \tau_h\tau_h$; OS isolated, ZZ EC90 selection",
                 fontsize=15)
        fig.text(0.125, -0.012, "Bands: MC statistical uncertainty", fontsize=12, color="0.35")
        save_figure(fig, args.output_dir, f"MX800_MY_comparison_{group}")
    (args.output_dir / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
    print(f"Wrote 20 figures in PNG and PDF to {args.output_dir}")


if __name__ == "__main__":
    main()
