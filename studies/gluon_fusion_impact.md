# Gluon-induced ZZ and ZH: normalization and DNN-template impact

Study date: 22 October 2026. Results use **2018, 59.741 fb⁻¹**, combining the
OS-isolated eτ, μτ and ττ channels. They compare the affected process templates,
not fitted signal strengths, significances or exclusion limits.

**The ggZH template has measurable acceptance and score-shape differences from
qqZH. The ggZZ sample supports a preliminary resolved-category comparison, but
does not have enough selected events to determine the high-mass PNN tail.**

## Artifacts and reproduction

- [All 72 comparison plots (PDF)](/grid_mnt/data__data.polcms/cms/cuisset/cmt/studies/gluon_fusion_261022/comparisons.pdf)
- [Normalized ROOT templates, including Sumw2](/grid_mnt/data__data.polcms/cms/cuisset/cmt/studies/gluon_fusion_261022/normalized_templates.root)
- [Yields and tail ratios, separately per channel and combined](/grid_mnt/data__data.polcms/cms/cuisset/cmt/studies/gluon_fusion_261022/yields.csv)
- [Input paths, cross sections and luminosity](/grid_mnt/data__data.polcms/cms/cuisset/cmt/studies/gluon_fusion_261022/provenance.json)
- [Generator audit](/grid_mnt/data__data.polcms/cms/cuisset/cmt/studies/gluon_fusion_261022/generator_audit.json)

The ROOT file contains `baseline`, `qq_only`, `gg`, and `explicit` histograms for
each process/category/feature. JSON preserves the individual input-bin yields
and variances. Plots show unit-area shapes, expected event yields, and the
explicit/baseline ratio with MC statistical errors. Theory errors are not
included in these error bars. Ratios in bins with empty gg MC are omitted;
their MC interval is undefined in the CSV, rather than reported as zero error.

The executable analysis is `studies/gluon_fusion_impact.py`; corrected law
commands are recorded at the end of
`ToRun/specialPlots/gluon_gluon_ZZ_ZH_ggZZ_ggZH.sh`. After `source setup.sh`:

```bash
MPLCONFIGDIR=/tmp/gluon_mpl env -u PYTHONPATH studies/.pixi/envs/default/bin/python studies/gluon_fusion_impact.py
```

## Normalizations

Only the two gg entries in `config/xs_config.py` were changed. All qq cross
sections retain their intentional inclusive normalization.

| Dataset | Cross section used (pb) | Decay content |
| --- | ---: | --- |
| ggZZ | 0.0229513 | One Z→bb and one Z→ττ |
| ggZH_HToBB_ZToLL | 0.00770203 | H→bb and Z→ee, μμ or ττ |

For **ggZZ**, [Caola et al., Eq. (16)](https://arxiv.org/abs/1509.06734)
give an NLO estimate of 5.1 ± 0.4 fb for **e⁺e⁻μ⁺μ⁻**, with both dilepton masses
between 60 and 120 GeV. This is not the inclusive ZZ cross section. Converting
to bbττ in the narrow-width approximation gives

```
sigma(ggZZ,bbtautau) = 0.0051 / [2 BR(Z→ee) BR(Z→μμ)]
                            × [2 BR(Z→bb) BR(Z→ττ)]
                     = 0.0229513 pb.
```

The implied inclusive ggZZ rate is approximately 2.25 pb. This conversion is an
on-shell normalization estimate: it does not replace a decay-specific NLO
calculation, and the reference's mass window, electroweak inputs and light-quark
approximation are additional limitations. Its quoted 8% rate uncertainty does
not cover every modeling difference in the private sample. The alternative
generator-based estimate `0.78 pb × 1.7 × 2 BRbb BRττ ≈ 0.0135 pb` is about 41%
lower; it should not be mistaken for an independently established inclusive
NLO rate. The normalization choice is material for interpreting this small MC.

The production fragment explicitly applies `generator * zToBB * zToTauTau`.
An audit of **every one of the 8,300 NanoAOD events** finds both decays and two
stable LHE Z bosons. Thus these files do not contain a bbbb/bbττ/ττττ mixture;
no extra `(BRbb+BRττ)²` or conditional decay fraction belongs in their weight.

For **ggZH**, the highest-order benchmark used here is the 2026 exact-NLO-matched
NLO+NLL result, **130.95 fb at 13 TeV**, from
[Banerjee et al., Table 3](https://arxiv.org/abs/2605.24131).
Multiplication by BR(H→bb)=0.5824 and
BR(Z→ee)+BR(Z→μμ)+BR(Z→ττ)=0.100990 gives the configured 0.00770203 pb.
No additional Z→ττ branching factor is applied after event selection.
The paper quotes scale uncertainty +19.5%/−15.6% for this rate.

For comparison, the updated Higgs working group fixed-order NLO prediction is
**118.4 fb**, including top-mass effects, from
[Campillo Aveleira et al., Table 1](https://arxiv.org/abs/2508.09905).
It gives 0.00696388 pb after decays: the previous XSDB value, 0.006954 pb, was
already consistent with this to 0.14%. The older YR4 NLO+NLL prediction is
[122.7 fb](https://twiki.cern.ch/twiki/bin/view/LHCPhysics/CERNYellowReportPageAt13TeV#ZH_Process).
The newer resummation benchmark is 10.76% above the previous configured rate;
it is a research prediction, distinct from the updated working-group NLO
recommendation. The CSV includes both fixed-order NLO and YR4 alternatives.
With the inclusive total held fixed, their corrections relative to baseline
scale as `(R−1) × 118.4/130.95` or `(R−1) × 122.7/130.95`.

All templates retain the simulated differential shape. Multiplying by an
inclusive higher-order cross section does not give them differential NLO or
NLO+NLL accuracy. For example, the complete NLO ggZZ calculation finds an
invariant-mass-dependent K factor, falling from about 1.8 near threshold to 1.4
at 1 TeV; see [Agarwal et al.](https://arxiv.org/abs/2404.05684).

## Comparison prescription

For each dataset, the central histogram is normalized with
`sigma × lumi / sum_genw`. Denominators are added across input files within
each category/channel, and are never added across the three channels.

Writing `Q` for the existing inclusive-normalized qq template and `G` for the
physical gg template, the comparison is

```
baseline = Q
explicit = (1 − fgg) Q + G
fgg      = sigma_gg / sigma_existing_inclusive
```

This preserves the existing inclusive cross section before selections while
allowing acceptance, category migration, and DNN shape to change. It avoids
double counting gg. The fractions are 13.344% for ZZ→bbττ and 15.979% for
ZH→bbℓℓ, using the actual existing 0.172 and 0.0482 pb normalizations.

For ZH-analysis inputs, both complementary qq datasets
`zh_ztt_hbb_signal` and `zh_ztt_hbb_background` are included, each with its own
filtered denominator. Their sum has the same Z→ee,μμ,ττ decay content as ggZH.
This is the total H→bb,Z→ℓℓ contribution in the ZH selection; it does not
separately measure the fitted Z→ττ signal and its ee/μμ contamination.

## SM DNN results

The table compares the full selected yield and the yield above **SM DNN score
0.99**, combining channels. Errors below are MC statistical only.

| Template and category | Baseline events, all scores | gg events, all scores | Explicit/baseline, all scores | Explicit/baseline, score >0.99 |
| --- | ---: | ---: | ---: | ---: |
| ZH, resolved 1b | 4.306 | 1.901 | 1.282 ± 0.006 | 1.204 ± 0.011 |
| ZH, resolved 2b | 5.651 | 2.522 | 1.286 ± 0.005 | 1.228 ± 0.006 |
| ZH, boosted bb + HPS τ | 0.1747 | 0.05650 | 1.164 ± 0.025 | 0.968 ± 0.025 |
| ZH, boosted bb + boosted τ | 0.3002 | 0.02821 | 0.934 ± 0.006 | 0.888 ± 0.007 |
| ZZ, resolved 1b | 33.38 | 5.878 | 1.043 ± 0.029 | see CSV; limited gg statistics |
| ZZ, resolved 2b | 28.24 | 5.288 | 1.054 ± 0.029 | see CSV; limited gg statistics |
| ZZ, boosted bb + boosted τ | 1.032 | 0.3772 | 1.232 ± 0.220 | see CSV; only three gg events |

The ggZH effect is therefore not reproduced by a single common normalization
change. Resolved-category acceptance is enhanced relative to qqZH, while the
boosted-τ acceptance is reduced. Within each category, ggZH also has a softer
high-score distribution. For boosted τ, approximately 16% of selected ggZH,
versus 32% of qqZH, survives score 0.99. The mixture's high-score change is
about −11%, compared with −7% for its full selected yield.

The resolved ggZZ estimates show approximately +4–5% changes in selected
yield. These are preliminary estimates, with effective gg MC counts about 39
and 43. They are insufficient to establish fine score-shape differences.

## Resonance PNNs and high-mass searches

Comparisons cover mass hypotheses 0.5, 1, 2, 3 and 5 TeV. For ZZ boosted τ,
the **retrained** PNN is used; the HPS categories use the standard PNN.
The available ZH-analysis templates use the **original ZH PNN**, not the newer
retrained boosted-τ model. This distinction matters when applying the result
to a current likelihood.

For the ZH boosted-τ category and **PNN score >0.99**:

| Mass hypothesis | Baseline ZH events | ggZH events | Explicit/baseline |
| --- | ---: | ---: | ---: |
| 1 TeV | 0.2879 | 0.02375 | 0.923 ± 0.006 |
| 2 TeV | 0.2428 | 0.01648 | 0.908 ± 0.006 |
| 3 TeV | 0.1117 | 0.005679 | 0.891 ± 0.007 |
| 5 TeV | 0.01073 | 0.000359 | 0.874 ± 0.018; gg effective count ≈5 |

At 3 TeV the ggZH unit-area tail efficiency is about **0.54 times** the qqZH
efficiency. After mixing, the selected-rate reduction is about 6.6%, and the
additional normalized-shape change in this tail is about 4.6%. The absolute
tail correction is only **−0.0122 events in 2018**. A visible process-level
ratio is therefore not evidence for a large change in the total-background
prediction or in a limit. In HPS categories, the multi-TeV high-score
expectations are also small and frequently statistically sparse.

The ggZZ result is more restrictive statistically. After the corrected filter,
there are **49 resolved-1b, 52 resolved-2b, three boosted-τ, and one boosted-HPS**
OS-isolated entries. The single boosted-HPS entry has zero final weight. None
of the three boosted-τ events passes retrained PNN score 0.9 at the tested
mass hypotheses. This does **not** demonstrate that the physical ggZZ tail
vanishes. The apparent −13.3% mixture shift in an empty gg bin is simply the
qq subtraction and cannot be assigned a zero MC uncertainty or used as a
measured shape correction.

## Interpretation and validation

For an SM analysis, using explicit ggZH changes the relative category yields
and the signal-like score tail. It merits dedicated templates or a modeled
shape/acceptance variation. A fitted signal-strength bias cannot be inferred
from a single yield ratio: background composition, nuisance parameters and
the fitted binning matter.

For the high-mass searches, the available ggZH comparison shows a softer
tail but a very small absolute correction. The present ggZZ sample cannot
determine the corresponding effect. A larger sample, preferably enriched in
high diboson mass or boson pT with a measured filter efficiency, is needed
before adopting a high-mass ggZZ template or claiming that its impact is
negligible. The provided ggZH dataset covers H→bb; no conclusion about
ggZH with H→ττ,Z→bb is established from these decays.

The original `prod_260830c` ggZZ preprocessing and its downstream outputs are
empty: the previous filter required LHE b and τ daughters that do not exist
for Pythia Z decays. `Tools/Tools/python/gen_information.py` now also accepts
two stable LHE Z bosons with explicit Z→bb and Z→ττ daughters in GenPart.
The original matrix-element-decay selection remains available. A separate
`test_ggZZ_pythia_261022` production was successfully run through preprocessing,
categorization, DNN inference, joining, merging and PrePlot. Its denominator
sums to 8,300, with 2,690 events surviving preprocessing.

Historical float32 bin-edge differences are tolerated only below 10⁻⁷.
Historical underflow/overflow scores are folded to the endpoints, following
the `[0,1]` score clamping now implemented in `config/base_config.py`. This is
particularly relevant for old multi-TeV PNNs with tiny scores. Tail cuts are
at common bin boundaries: 0.8, 0.9, 0.97 and 0.99.

An additional synthetic RDF check retains both matrix-element and Pythia
bbττ decays and rejects bbbb, four-τ and non-ZZ cases. Validation checks all
72 saved template sets against the explicit mixture
formula and their propagated Sumw2 variances. All 87 recorded histogram input
paths were read successfully; no requested feature is unavailable. No
generated ROOT files, plots or logs were placed in the repository.
