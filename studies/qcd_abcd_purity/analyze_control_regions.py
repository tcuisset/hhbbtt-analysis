#!/usr/bin/env python3
"""Measure the MC subtraction and simulated-signal yields in 2018 ZZ ABCD regions.

The script reads the data and aggregate background histograms from the
FeatureHistogram ROOT files.  Integrals include underflow and overflow bins,
matching FeatureHistogram's IntegralAndError(0, nbins + 1) convention.
"""

from __future__ import annotations

import argparse
import csv
import fnmatch
import math
import re
import sys
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

import uproot


DEFAULT_STORE_ROOT = Path(
    "/grid_mnt/data__data.polcms/cms/cuisset/cmt/FeatureHistogram/bul_2018_ZZ_v12"
)
CHANNELS = ("etau", "mutau", "tautau")
REGIONS = (
    ("A", "os_iso", True),
    ("B", "ss_iso", False),
    ("C", "os_inviso", False),
    ("D", "ss_inviso", False),
)
CSV_FIELDS = (
    "config",
    "category",
    "campaign",
    "process_group",
    "feature",
    "signal_hypothesis",
    "channel",
    "region",
    "region_selection",
    "data_yield",
    "data_stat",
    "mc_background",
    "mc_background_stat",
    "mc_subtraction_fraction",
    "qcd_residual",
    "qcd_residual_stat",
    "qcd_purity_proxy",
    "qcd_purity_proxy_stat",
    "signal_process",
    "signal_yield",
    "signal_stat",
    "signal_to_data",
    "signal_to_data_stat",
    "signal_normalization",
)


def sum_array(values) -> float:
    return math.fsum(float(value) for value in values.flat)


def histogram_yield(root_file, process_name: str) -> tuple[float, float]:
    """Return flow-inclusive integral and variance for a histogram."""
    hist = root_file[f"histograms/{process_name}"]
    values = hist.values(flow=True)
    variances = hist.variances(flow=True)
    value = sum_array(values)
    # Observed-data histograms can omit Sumw2; for unit-weight data, variance=N.
    variance = sum_array(variances) if variances is not None else max(value, 0.0)
    return value, max(variance, 0.0)


def feature_from_a_filename(path: Path, channel: str, process_group: str) -> str | None:
    suffix = f"__{channel}_os_iso__pg_{process_group}__qcd__prerebin.root"
    if not path.name.endswith(suffix):
        return None
    return path.name[: -len(suffix)]


def region_file(root_dir: Path, feature: str, channel: str, region_suffix: str,
                is_signal_region: bool, process_group: str) -> Path:
    qcd_part = "__qcd" if is_signal_region else ""
    filename = (
        f"{feature}__{channel}_{region_suffix}__pg_{process_group}"
        f"{qcd_part}__prerebin.root"
    )
    return root_dir / filename


def matching_signal(feature: str, process_group: str, explicit_signal: str | None):
    if explicit_signal:
        return explicit_signal, "user-specified"
    mass_match = re.search(r"_M(\d+)$", feature)
    if mass_match:
        return f"ggXZZbbtt_M{mass_match.group(1)}", "1 pb cross-section sample"
    if process_group == "datacard_auto":
        return "zz_sl_signal", "nominal SM normalization"
    return "", "not inferred"


def categories_for_campaign(store_root: Path, campaign: str, requested: list[str] | None):
    if requested:
        return requested
    return sorted(
        path.name
        for path in store_root.glob("cat_*")
        if (path / campaign / "root").is_dir()
    )


def features_for_category(root_dir: Path, channels: list[str], process_group: str,
                          patterns: list[str]) -> dict[str, list[str]]:
    result = {}
    for channel in channels:
        suffix = f"__{channel}_os_iso__pg_{process_group}__qcd__prerebin.root"
        found = {
            feature
            for path in root_dir.glob(f"*{suffix}")
            if (feature := feature_from_a_filename(path, channel, process_group)) is not None
            and any(fnmatch.fnmatchcase(feature, pattern) for pattern in patterns)
        }
        result[channel] = sorted(found)
    return result


def format_value(value) -> str:
    if value is None:
        return ""
    if isinstance(value, (float, int)):
        if not math.isfinite(value):
            return ""
        return f"{value:.10g}"
    return str(value)


def analyze_one(store_root: Path, category: str, campaign: str, process_group: str,
                feature: str, channel: str, explicit_signal: str | None):
    root_dir = store_root / category / campaign / "root"
    signal_process, signal_normalization = matching_signal(
        feature, process_group, explicit_signal
    )
    mass_match = re.search(r"_M(\d+)$", feature)
    signal_hypothesis = f"M{mass_match.group(1)}" if mass_match else "SM"
    measurements = {}
    missing = []

    for region_label, region_suffix, is_signal_region in REGIONS:
        path = region_file(
            root_dir, feature, channel, region_suffix, is_signal_region, process_group
        )
        if not path.is_file():
            missing.append(str(path))
            continue
        with uproot.open(path) as root_file:
            data, data_variance = histogram_yield(root_file, "data")
            background, background_variance = histogram_yield(root_file, "background")
            if signal_process:
                try:
                    signal, signal_variance = histogram_yield(root_file, signal_process)
                except (KeyError, uproot.exceptions.KeyInFileError):
                    signal, signal_variance = None, None
            else:
                signal, signal_variance = None, None

        residual = data - background
        data_stat = math.sqrt(data_variance)
        background_stat = math.sqrt(background_variance)
        residual_stat = math.sqrt(data_variance + background_variance)
        if data != 0:
            subtraction_fraction = background / data
            purity = residual / data
            purity_stat = math.sqrt(
                background_variance / (data * data)
                + (background * background * data_variance) / (data ** 4)
            )
            signal_to_data = signal / data if signal is not None else None
            signal_to_data_stat = (
                math.sqrt(
                    signal_variance / (data * data)
                    + (signal * signal * data_variance) / (data ** 4)
                )
                if signal is not None
                else None
            )
        else:
            subtraction_fraction = purity = purity_stat = None
            signal_to_data = signal_to_data_stat = None

        measurements[region_label] = {
            "config": "bul_2018_ZZ_v12",
            "category": category,
            "campaign": campaign,
            "process_group": process_group,
            "feature": feature,
            "signal_hypothesis": signal_hypothesis,
            "channel": channel,
            "region": region_label,
            "region_selection": region_suffix,
            "data_yield": data,
            "data_stat": data_stat,
            "mc_background": background,
            "mc_background_stat": background_stat,
            "mc_subtraction_fraction": subtraction_fraction,
            "qcd_residual": residual,
            "qcd_residual_stat": residual_stat,
            "qcd_purity_proxy": purity,
            "qcd_purity_proxy_stat": purity_stat,
            "signal_process": signal_process,
            "signal_yield": signal,
            "signal_stat": math.sqrt(signal_variance) if signal_variance is not None else None,
            "signal_to_data": signal_to_data,
            "signal_to_data_stat": signal_to_data_stat,
            "signal_normalization": signal_normalization,
        }

    if missing:
        return [], missing
    return [measurements[region] for region in ("A", "B", "C", "D")], []


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--store-root", type=Path, default=DEFAULT_STORE_ROOT)
    parser.add_argument("--campaign", required=True)
    parser.add_argument("--process-group", required=True)
    parser.add_argument("--categories", nargs="+", help="Defaults to categories with this campaign.")
    parser.add_argument("--channels", nargs="+", default=list(CHANNELS), choices=CHANNELS)
    parser.add_argument(
        "--features",
        nargs="+",
        default=["*"],
        help="Feature names or fnmatch patterns; defaults to all available features.",
    )
    parser.add_argument(
        "--signal-process",
        help="Override signal process inference (use zz_sl_signal for the SM point).",
    )
    parser.add_argument(
        "--workers",
        type=int,
        default=8,
        help="Concurrent ROOT-file readers (default: 8).",
    )
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()

    store_root = args.store_root.resolve()
    categories = categories_for_campaign(store_root, args.campaign, args.categories)
    if not categories:
        parser.error(f"No categories found with campaign {args.campaign!r} under {store_root}")

    cases = []
    for category in categories:
        root_dir = store_root / category / args.campaign / "root"
        features_by_channel = features_for_category(
            root_dir, args.channels, args.process_group, args.features
        )
        for channel, features in features_by_channel.items():
            for feature in features:
                cases.append((category, feature, channel))

    rows = []
    missing_count = 0
    with ThreadPoolExecutor(max_workers=max(1, args.workers)) as executor:
        futures = {
            executor.submit(
                analyze_one,
                store_root,
                category,
                args.campaign,
                args.process_group,
                feature,
                channel,
                args.signal_process,
            ): (category, feature, channel)
            for category, feature, channel in cases
        }
        for completed, future in enumerate(as_completed(futures), start=1):
            category, feature, channel = futures[future]
            result, missing = future.result()
            if missing:
                missing_count += 1
                print(
                    f"Skipping {category}/{feature}/{channel}; missing: "
                    + ", ".join(Path(path).name for path in missing),
                    file=sys.stderr,
                )
            else:
                rows.extend(result)
            if completed % 50 == 0 or completed == len(cases):
                print(f"Processed {completed}/{len(cases)} points.", flush=True)

    if not rows:
        parser.error("No complete four-region ABCD file sets were found.")

    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w", newline="") as csv_file:
        writer = csv.DictWriter(csv_file, fieldnames=CSV_FIELDS)
        writer.writeheader()
        for row in sorted(rows, key=lambda r: (r["category"], r["channel"], r["feature"], r["region"])):
            writer.writerow({key: format_value(value) for key, value in row.items()})

    print(
        f"Wrote {len(rows)} region rows for {len(cases) - missing_count} complete "
        f"feature/category/channel points to {args.output} "
        f"({missing_count} incomplete points skipped)."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
