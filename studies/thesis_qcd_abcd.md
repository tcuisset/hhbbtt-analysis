# Kinematic histograms for a thesis ABCD example

Produced on 2026-11-12 using `bul_2018_ZZ_v12`, category
`ZZ_EC90_resolved_1b_HPSTau`, for both `mutau` and `tautau`.
The variables are `Ztt_mass` (visible ditau mass, 40 bins over 0–150 GeV),
`Ztt_pt` (visible ditau transverse momentum, 40 bins over 0–200 GeV), and
`Zbb_mass` (dijet mass, 30 bins over 0–250 GeV).

## Output

The output directory is
`/grid_mnt/data__data.polcms/cms/cuisset/cmt/FeatureHistogram/bul_2018_ZZ_v12/cat_ZZ_EC90_resolved_1b_HPSTau/thesis_abcd_261112/`.

It contains 24 ROOT files under `root/`, 24 matching JSON files under `yields/`,
and `validation_yields.csv` with flow-inclusive integrals and full ROOT paths.
For each feature and channel, the four filenames follow this pattern:

```text
Ztt_mass__tautau_os_iso__pg_datacard_res_auto__qcd.root
Ztt_mass__tautau_ss_iso__pg_datacard_res_auto.root
Ztt_mass__tautau_os_inviso__pg_datacard_res_auto.root
Ztt_mass__tautau_ss_inviso__pg_datacard_res_auto.root
```

Replace `Ztt_mass` and `tautau` for the other variables and channel.
Inside each ROOT file, `histograms/data` contains observed data. The nominal
MC groups are `dy`, `tt`, `wjets`, `tw`, `vv_v`, `singlet`, `ewk`, `ttX`, and
`VH`, all under `histograms/`. The category-dependent `datacard_res_auto`
grouping combines ttH and ttV contributions in `ttX`, and the configured
Higgs contributions in `VH`. SM ZZ→bbττ is included in `vv_v` via `zz_bbtt`.
BSM signal datasets are excluded.

`histograms/background` is the sum of MC backgrounds in B/C/D. In A it
includes the QCD prediction as well: use the separate MC groups, or subtract
`histograms/qcd` from `histograms/background`, to obtain MC alone in A.
No systematic variations were requested; statistical errors are retained,
including the framework's sparse-bin treatment in the QCD estimate.

## ABCD example

Use A = `os_iso`, B = `ss_iso`, C = `os_inviso`, D = `ss_inviso`.
For the QCD residual in each control region, subtract the MC background from
data. The predicted A normalization is `(data−MC)_B * (data−MC)_C /
(data−MC)_D`. The current configuration takes the QCD shape from B (`ss_iso`)
for these resolved categories. That shape is normalized by the ABCD result,
and is stored as `histograms/qcd` in the A file.

The `tautau` example has the following integrals, including underflow and overflow
(shown for `Ztt_mass`; all three variables describe the same selected events):

| Region | Data | MC background | Data−MC |
|---|---:|---:|---:|
| B: ss_iso | 1026 | 103.81 | 922.19 |
| C: os_inviso | 17876 | 2188.94 | 15687.06 |
| D: ss_inviso | 12032 | 824.29 | 11207.71 |

This gives a QCD prediction of 1290.76 events in A. A contains 3134 observed
events. The data-minus-MC fractions in B/C/D are approximately 89.9%, 87.8%,
and 93.1%, making `tautau` a useful illustration of QCD-dominated controls.
These fractions are subtraction-based estimates of purity, not truth labels.

## Provenance and reproduction

The command is recorded in `ToRun/specialPlots/thesis_qcd_abcd.sh`.
It reuses `prod_260830c_catPlot` PrePlot histograms, with `PrePlot-no-run`
preventing missing inputs from launching ntuple processing. That production's
resolved background/data recipe is in `ToRun/XToYY/commands_XToYY_cat.sh`:
it uses `preplot_fix_met` and `prod_250516_linkFix_Feb26` MergeCategorization
inputs, which link to `prod_250516` for MC and
`prod_250516_kinfit_fixResolutionData` for data.

The run used eight local workers. Luigi reported eight successful
FeatureHistogram tasks and one successful wrapper, with 608 existing
MergePrePlot dependencies and no missing inputs or failures. Validation
checks all output files, finite histogram contents and variances, matching
binning across regions/channels, background process sums, absence of BSM
signals and systematic variations, and agreement of QCD normalization with
the flow-inclusive B*C/D calculation.
