Proposed referee response

The acceptance × efficiency is quantified below for the simulated HH, ZZ,
and the two ZH decay assignments. The denominator is the generator-weighted
number of bbττ events before reconstruction-level selections, after the
generator-level decay filter. Thus, the branching fraction to bbττ is not
included. The four Run 2 periods are combined using their integrated
luminosities. All entries are percentages; uncertainties are from finite
simulation statistics only.

| Signal | Ditau + bb candidates | Corresponding elliptical mass selection | Final corresponding signal regions |
|---|---:|---:|---:|
| HH → bbττ (ggF SM) | 10.024 ± 0.028 | 9.392 ± 0.027 | 5.488 ± 0.021 |
| ZZ → bbττ | 1.640 ± 0.011 | 1.517 ± 0.011 | 0.790 ± 0.008 |
| Z(bb)H(ττ) | 4.095 ± 0.014 | 3.885 ± 0.014 | 1.869 ± 0.010 |
| Z(ττ)H(bb) | 3.051 ± 0.008 | 2.856 ± 0.008 | 1.391 ± 0.006 |

For the HH comparison, the mass ellipse is centred at
(mττ, mbb) = (125, 125) GeV and uses the same semiaxes as the ZZ ellipse,
(120, 165.5) GeV. The other reconstruction, tagging, charge and isolation
requirements are kept consistent with this analysis. This HH entry is a
comparison under the specified selection, rather than the efficiency of a
published HH analysis. The ZH entries in the last column refer to each
decay assignment's corresponding mass region, including the mass-plane
division between the two ZH hypotheses.

The acceptance × efficiency at candidate selection is smaller than for HH
by factors of 6.11 for ZZ, 2.45 for Z(bb)H(ττ), and 3.29 for Z(ττ)H(bb).
The elliptical selections retain 92.5%, 94.9%, and 93.6% of these respective
candidate samples, compared with 93.7% for HH. The main relative penalty is
therefore already present at candidate selection.

Both ZH decays also populate the other assignment's signal regions. Counting
both mutually exclusive ZH region sets gives final efficiencies of
(2.260 ± 0.011)% for Z(bb)H(ττ) and (1.655 ± 0.006)% for Z(ττ)H(bb).
For the complete final region sets, the ZZ and two ZH efficiencies are
14.4%, 41.2%, and 30.2% of the HH value, corresponding to relative
reductions of 85.6%, 58.8%, and 69.8%, respectively.

Calculation details and reproducibility

The calculation uses signed generator weights:

`Aε(stage, year) = Σselected genWeight / Σfiles sum_genw[1]`.

The histogram is named `sum_genw` in the files (the requested `gen_sumw`
denominator). Its bin error supplies the generated sum of squared weights.
No luminosity normalization or bbττ branching fraction multiplies this
ratio. Detector scale factors, pileup weights, theory reweighting and HEM
weights are not applied: these numbers measure nominal simulated selection
acceptance × efficiency, rather than corrected expected yields.

The candidate stage requires `0 <= pairType <= 2` and either two selected
AK4 jets (`bjet1_JetIdx >= 0 && bjet2_JetIdx >= 0`) or a selected AK8 jet
(`fatjet_JetIdx >= 0`). Trigger/offline lepton requirements and event filters
already applied in preprocessing are included. Opposite-sign and tight tau
isolation requirements are imposed at the final stage, not at the first two
stages. AK4 b tagging and AK8 ParticleNet tagging enter the final topology
categories. The final categories are the union of resolved-2b/HPS,
resolved-1b/HPS, boosted-bb/HPS and boosted-bb/boosted-τ, summed over eτh,
μτh and τhτh. No additional DNN threshold is imposed; the final discriminant
is used as a shape.

The ellipses are

`((mττ - cττ)/aττ)^2 + ((mbb - cbb)/abb)^2 < 1`:

| Hypothesis | cττ [GeV] | cbb [GeV] | aττ [GeV] | abb [GeV] |
|---|---:|---:|---:|---:|
| HH comparison | 125 | 125 | 120 | 165.5 |
| ZZ | 95 | 85 | 120 | 165.5 |
| Z(bb)H(ττ) | 125 | 85 | 100 | 131 |
| Z(ττ)H(bb) | 85 | 115 | 92 | 130 |

Here mττ is the stored FastMTT mass `Xtt_svfit_mass`. For boosted-bb
categories, mbb is the AK8 softdrop mass; otherwise it is the invariant mass
of the two selected, smeared AK4 jets. Z(bb)H(ττ) uses
`mbb <= 1.33*mττ - 40 GeV` and Z(ττ)H(bb) uses its complement in the final
regions. The ellipse-only column does not include this division.

The integrated luminosities used are 59.741, 41.529, 16.800 and 19.500 fb⁻¹
for 2018, 2017, 2016 postVFP and 2016 preVFP, respectively. Efficiencies,
rather than raw sums of generator weights from different years, are
luminosity averaged. Statistical errors include the correlation between
each selected subset and its generated denominator:

`Var(Aε) = [(1 - 2*Aε)*Σselected w² + (Aε)²*Σgenerated w²] / (Σgenerated w)²`.

Input production provenance, with `{year}` spanning all four periods and
the output store at `/grid_mnt/data__data.polcms/cms/cuisset/cmt`:

| Selection | Task/config/category | Version |
|---|---|---|
| Inclusive candidate and ellipse stages | `PreprocessRDF/bul_{year}_{analysis}_v12/{sample}/cat_base_selection` | `prod_250516` |
| Final resolved HPS | `MergeCategorization/.../cat_{hypothesis}_{resolved_1b,resolved_2b}_HPSTau` | `prod_250516` (the resolved `prod_250516_fixEC` and ZZ `prod_250516_linkFix_Feb26` aliases resolve here) |
| Final boosted-bb HPS | `MergeCategorization/.../cat_{hypothesis}_boosted_bb_HPSTau` | `prod_250516_fixEC` |
| Final boosted-bb boosted-τ, ZZ and ZH | `MergeCategorization/.../cat_{hypothesis}_boosted_bb_boostedTau` | `prod_251029_systs_DNNretrained_v1` |
| HH comparison | Recomputed directly from the inclusive HH preprocessing output using the specified HH ellipse | `prod_250516` (no newer HH boosted-τ production is available) |

`{sample}` is `ggf_sm`, `zz_sl_signal`, `zh_zbb_htt_signal` or
`zh_ztt_hbb_signal`. The inclusive analysis configs are `ZZ`, `ZZ`,
`ZbbHtt` and `ZttHbb`, respectively. ZH migration uses both ZH configs for
each physical sample. Hypothesis category prefixes are `ZZ_EC90`,
`ZbbHtt_OC90` and `ZttHbb_OC90`.

Recipes checked: `ToRun/ZZ/law_commands_ZZ_15.sh`,
`law_commands_ZZ_13.sh`, `law_commands_ZZ_13b.sh`,
`law_commands_ZZ_14_systs.sh`, and `ZH_SM_signal_cutflow.sh`.
Selections are from `config/base_config.py`, `base_config_ZZ.py`,
`base_config_ZbbHtt.py`, `base_config_ZttHbb.py` and the CMSSW
`HHJetsCategoryInterface::GetJetCategory` implementation. Year-specific
DeepJet and ParticleNet working points are used.

Validation: the independent candidate-ntuple calculation reproduces both
the selected event counts and signed-weight sums in all 48 corresponding
`prod_250516`/`prod_250516_fixEC` category files (four periods × three
signals × four topologies). Final values then use the newer boosted-τ
files. Each category denominator agrees with its inclusive preprocessing
denominator. Selected event identities are checked for overlaps across the
mixed productions and both ZH hypotheses before their efficiencies are
summed. The inclusive candidate/ellipse stages use the latest available
inclusive production; the final column uses the category-specific newer
production where available.

To reproduce, from the repository root:

```bash
source setup.sh
python3 studies/signal_acceptance_efficiency.py \
  --output /tmp/signal_acceptance_efficiency_validated.json
```

The JSON contains exact per-year weighted numerators, denominators,
statistical uncertainties, category breakdowns, ZH migration, and resolved
input-file paths. No new ntuples or batch production are needed.
