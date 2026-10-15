#!/usr/bin/env python3
"""Copy the ZZ DNN histograms into the XToYY signal namespaces.

For every top-level directory matching
``dnn_ZZ_retrainedBoosted_100b_M<number>`` in a ROOT file, this copies its
histograms to one XToYY directory per requested MY value.  Histogram names
are updated as well, including all suffixes (for example systematic
variations).

With ``--production-bkg``, files are read from that background production for
datasets other than ``ggXToYYbbtt_*`` and written to the corresponding file
under ``--production``.  A missing destination file is seeded from its source.

ROOT must be available in the CMSSW environment, e.g. after::

    source setup.sh
"""

from __future__ import annotations

import argparse
import re
import shutil
import sys
from pathlib import Path
from typing import Iterable

import ROOT


DEFAULT_CATEGORIES = (
    "cat_ZZ_EC90_resolved_2b_HPSTau",
    "cat_ZZ_EC90_resolved_1b_HPSTau",
)
DEFAULT_TARGET_MY = ("80", "100", "200")
DATASET_RE = re.compile(r"^ggXToYYbbtt_MX(?P<mX>\d+)_MY(?P<mY>\d+)$")
LEGACY_DESTINATION_RE = re.compile(
    r"^dnn_XToYY_MX(?P<mass>\d+)_M(?P<my>\d+)$"
)


def repair_legacy_destination_directories(
    destination_file,
    source_masses: set[int] | None,
    *,
    dry_run: bool = False,
    verbose: bool = False,
) -> int:
    """Move old ``..._M<MY>`` directories to the corrected ``..._MY<MY>`` name."""

    legacy_directories = []
    for key in destination_file.GetListOfKeys():
        if not key.GetClassName().startswith("TDirectory"):
            continue
        match = LEGACY_DESTINATION_RE.fullmatch(key.GetName())
        if match is None:
            continue
        mass = int(match.group("mass"))
        my = match.group("my")
        if source_masses is not None and mass not in source_masses:
            continue
        legacy_directories.append((mass, my, key.GetName()))

    repaired = 0
    for mass, my, legacy_name in sorted(legacy_directories):
        destination_name = f"dnn_XToYY_MX{mass}_MY{my}"
        legacy_dir = destination_file.GetDirectory(legacy_name)
        if not legacy_dir:
            continue
        keys = list(legacy_dir.GetListOfKeys())
        if dry_run:
            if verbose:
                print(f"  would rename {legacy_name} -> {destination_name}")
            repaired += len(keys)
            continue

        destination_dir = destination_file.GetDirectory(destination_name)
        if not destination_dir:
            destination_dir = destination_file.mkdir(destination_name)
        if not destination_dir:
            raise RuntimeError(
                f"could not create repaired ROOT directory {destination_name}"
            )

        for key in keys:
            source_object = legacy_dir.Get(key.GetName())
            if not source_object:
                raise RuntimeError(
                    f"could not read {legacy_name}/{key.GetName()} during repair"
                )
            cloned_object = source_object.Clone(key.GetName())
            if not cloned_object:
                raise RuntimeError(
                    f"could not clone {legacy_name}/{key.GetName()} during repair"
                )
            if cloned_object.InheritsFrom("TH1"):
                cloned_object.SetDirectory(0)
            destination_dir.WriteTObject(cloned_object, key.GetName(), "Overwrite")
            repaired += 1

        destination_file.rmdir(legacy_name)
        if destination_file.GetDirectory(legacy_name):
            raise RuntimeError(f"could not remove repaired ROOT directory {legacy_name}")
        if verbose:
            print(f"  renamed {legacy_name} -> {destination_name}")

    return repaired


def copy_histograms(
    source_path: Path,
    destination_path: Path,
    feature_prefix: str,
    target_my: Iterable[str],
    *,
    source_masses: Iterable[int] | None = None,
    fix_destination_dir_names: bool = False,
    dry_run: bool = False,
    verbose: bool = False,
) -> int:
    """Copy matching histograms from ``source_path`` into ``destination_path``."""

    in_place = source_path.resolve() == destination_path.resolve()
    if not in_place and not destination_path.exists():
        if dry_run:
            print(f"  would create {destination_path} from {source_path}")
        else:
            destination_path.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(source_path, destination_path)
            print(f"  created {destination_path} from {source_path}")

    source_file = None
    destination_file = None
    source_open_mode = "READ"
    target_my = tuple(str(my) for my in target_my)
    selected_source_masses = (
        None if source_masses is None else {int(mass) for mass in source_masses}
    )
    try:
        if in_place:
            source_file = ROOT.TFile.Open(
                str(source_path), "READ" if dry_run else "UPDATE"
            )
            destination_file = source_file
        else:
            source_file = ROOT.TFile.Open(str(source_path), source_open_mode)
            if dry_run:
                destination_file = (
                    ROOT.TFile.Open(str(destination_path), "READ")
                    if destination_path.exists()
                    else None
                )
            else:
                destination_file = ROOT.TFile.Open(str(destination_path), "UPDATE")

        if not source_file or source_file.IsZombie():
            raise RuntimeError(f"could not open source ROOT file: {source_path}")

        if destination_file is not None and (
            not destination_file or destination_file.IsZombie()
        ):
            raise RuntimeError(f"could not open destination ROOT file: {destination_path}")

        # The mass in the source directory is independent of the dataset mass.
        # For example, this matches every dnn_*_M200, dnn_*_M210, ... directory.
        source_prefix = f"{feature_prefix}_"
        source_dir_pattern = re.compile(
            rf"^{re.escape(source_prefix)}M(?P<mass>\d+)$"
        )
        source_directories = []
        for key in source_file.GetListOfKeys():
            source_dir_name = key.GetName()
            match = source_dir_pattern.fullmatch(source_dir_name)
            if match is None:
                continue
            source_mass = int(match.group("mass"))
            if (
                selected_source_masses is not None
                and source_mass not in selected_source_masses
            ):
                continue
            if not key.GetClassName().startswith("TDirectory"):
                continue
            source_dir = source_file.GetDirectory(source_dir_name)
            if source_dir:
                source_directories.append(
                    (source_mass, source_dir_name, source_dir)
                )

        repaired = 0
        if fix_destination_dir_names and destination_file is not None:
            repaired = repair_legacy_destination_directories(
                destination_file,
                selected_source_masses,
                dry_run=dry_run,
                verbose=verbose,
            )

        if not source_directories:
            print(
                f"WARNING: {source_path}: no matching TDirectory for {source_prefix}M<number>",
                file=sys.stderr,
            )
            return repaired

        copied = repaired
        for mx, source_dir_name, source_dir in sorted(source_directories):
            source_objects = []
            for key in source_dir.GetListOfKeys():
                source_name = key.GetName()
                source_object = source_dir.Get(source_name)
                if (
                    source_name.startswith(source_dir_name)
                    and source_object
                    and source_object.InheritsFrom("TH1")
                ):
                    source_objects.append((source_name, source_object))

            if not source_objects:
                print(
                    f"WARNING: {source_path}: no matching histograms in {source_dir_name}",
                    file=sys.stderr,
                )
                continue

            for my in target_my:
                destination_prefix = f"dnn_XToYY_MX{mx}_MY{my}"
                destination_dir_name = f"dnn_XToYY_MX{mx}_MY{my}"
                if verbose:
                    print(
                        f"  {source_path.name}: {source_dir_name} -> {destination_dir_name}"
                    )

                if dry_run:
                    copied += len(source_objects)
                    continue

                if destination_file is None:
                    continue

                destination_dir = destination_file.GetDirectory(destination_dir_name)
                if not destination_dir:
                    destination_dir = destination_file.mkdir(destination_dir_name)
                if not destination_dir:
                    raise RuntimeError(
                        f"could not create ROOT directory {destination_dir_name} in {destination_path}"
                    )

                for source_name, source_object in source_objects:
                    suffix = source_name[len(source_dir_name) :]
                    destination_name = destination_prefix + suffix

                    cloned_object = source_object.Clone(destination_name)
                    if not cloned_object:
                        raise RuntimeError(
                            f"could not clone {source_dir_name}/{source_name} in {source_path}"
                        )
                    cloned_object.SetDirectory(0)
                    destination_dir.WriteTObject(cloned_object, destination_name, "Overwrite")
                    copied += 1

        if destination_file is not None and not dry_run:
            destination_file.Flush()
        return copied
    finally:
        if destination_file is not None and destination_file is not source_file:
            destination_file.Close()
        if source_file is not None:
            source_file.Close()


def iter_input_files(
    preplot_root: Path,
    year: str,
    categories: Iterable[str],
    production: str,
    production_bkg: str | None = None,
) -> Iterable[tuple[Path, Path]]:
    """Yield source and destination ROOT files for signal or background mode."""

    campaign_name = f"bul_{year}_ZZ_v12"
    merge_preplot_root = preplot_root.parent / "MergePrePlot"
    dataset_glob = "*" if production_bkg is not None else "ggXToYYbbtt_*"
    dataset_names = set()
    roots_to_scan = [merge_preplot_root, preplot_root]
    if merge_preplot_root == preplot_root:
        roots_to_scan = [preplot_root]
    for root in roots_to_scan:
        campaign_dir = root / campaign_name
        for dataset in campaign_dir.glob(dataset_glob):
            if dataset.is_dir():
                dataset_names.add(dataset.name)

    for dataset_name in sorted(dataset_names):

        if production_bkg is None:
            match = DATASET_RE.fullmatch(dataset_name)
            if match is None:
                print(
                    f"WARNING: ignoring unrecognised dataset directory {dataset_name}",
                    file=sys.stderr,
                )
                continue
        elif dataset_name.startswith("ggXToYYbbtt_") or dataset_name.startswith("GluGluToXToZZ"):
            continue

        source_production = production_bkg or production
        for category in categories:
            merge_production_folder = (
                merge_preplot_root
                / campaign_name
                / dataset_name
                / category
                / source_production
            )
            selected_root = (
                merge_preplot_root
                if merge_production_folder.is_dir()
                else preplot_root
            )
            dataset = selected_root / campaign_name / dataset_name
            source_folder = dataset / category / source_production
            destination_folder = dataset / category / production
            for source_path in sorted(source_folder.glob("data__*.root")):
                yield source_path, destination_folder / source_path.name


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--year", default="2018")
    parser.add_argument(
        "--preplot-root",
        type=Path,
        default=Path("/data_CMS/cms/cuisset/cmt/PrePlot"),
        help="parent directory containing bul_<year>_ZZ_v12",
    )
    parser.add_argument(
        "--categories",
        nargs="+",
        default=list(DEFAULT_CATEGORIES),
        help="categories to process",
    )
    parser.add_argument(
        "--production",
        default="prod_260830c_option1",
        help="PrePlot production directory name",
    )
    parser.add_argument(
        "--production-bkg",
        default=None,
        help=(
            "background source production; when set, process datasets not named "
            "ggXToYYbbtt_* and write to --production"
        ),
    )
    parser.add_argument(
        "--feature-prefix",
        default="dnn_ZZbbtt_500bv",
        help="Prefix for the feature name ie specify 'dnn_ZZbbtt_500bv' for feature of form 'dnn_ZZbbtt_500bv_M300'"
    )
    parser.add_argument(
        "--target-my",
        nargs="+",
        default=list(DEFAULT_TARGET_MY),
        help="MY values for the destination histograms",
    )
    parser.add_argument(
        "--source-masses",
        nargs="+",
        type=int,
        default=None,
        help=(
            "optional source TDirectory masses to copy; by default all "
            "matching source masses are copied"
        ),
    )
    parser.add_argument(
        "--fix-destination-dir-names",
        action="store_true",
        help=(
            "rename legacy dnn_XToYY_MX<number>_M<MY> directories to the "
            "correct dnn_XToYY_MX<number>_MY<MY> form"
        ),
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="list the requested copies without modifying ROOT files",
    )
    parser.add_argument(
        "--verbose",
        action="store_true",
        help="print every source-to-destination directory operation",
    )
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    files = 0
    copied = 0
    failures = 0

    for source_path, destination_path in iter_input_files(
        args.preplot_root,
        args.year,
        args.categories,
        args.production,
        args.production_bkg,
    ):
        files += 1
        try:
            copied += copy_histograms(
                source_path,
                destination_path,
                args.feature_prefix,
                args.target_my,
                source_masses=args.source_masses,
                fix_destination_dir_names=args.fix_destination_dir_names,
                dry_run=args.dry_run,
                verbose=args.verbose,
            )
        except Exception as exc:
            failures += 1
            print(f"ERROR: {source_path} -> {destination_path}: {exc}", file=sys.stderr)

    action = "would copy" if args.dry_run else "copied"
    print(f"Processed {files} ROOT file(s); {action} {copied} histogram(s).")
    if failures:
        print(f"Encountered {failures} file error(s).", file=sys.stderr)
    return 1 if failures else 0


if __name__ == "__main__":
    raise SystemExit(main())
