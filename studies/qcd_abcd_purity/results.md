# Results: 2018 ZZ QCD control regions

## Scope and definition

The resonant scan covers 45 `dnn_ZZbbtt_500bv_M*` hypotheses, all three
channels, and all four categories with outputs in
`prod_250516_fixEC_dnnRes_v18`: `resolved_1b_HPSTau`,
`resolved_2b_HPSTau`, `boosted_bb_HPSTau`, and `boosted_bb_boostedTau`.
All 540 category/channel/mass points had complete A/B/C/D file sets. The SM
scan uses `dnn_ZZbbtt_500bv` from `prod_250516_fixEC_dnnNonRes_v43` and covers
all 12 category/channel points. The row-level results are in the two CSVs
alongside this note.

The subtraction fraction is the nominal aggregate background MC yield divided
by observed data. The QCD-purity proxy is one minus that fraction. It can be
negative when the simulated backgrounds exceed data; that is retained rather
than clipped. The percentages below are stable across resonant feature
binning because the yield integrates all bins, including flow bins.

## Background subtraction and QCD-purity proxy

Ranges are across the four categories and three channels.

| Region | MC subtraction / data | QCD-purity proxy | Lowest-purity point | Highest-purity point |
|---|---:|---:|---|---|
| B (`ss_iso`) | 10.1%–139.4% | −39.4%–89.9% | −39.4%, boosted bb HPS `etau` | 89.9%, resolved 1b HPS `tautau` |
| C (`os_inviso`) | 12.2%–97.0% | 3.0%–87.8% | 3.0%, resolved 2b HPS `etau` | 87.8%, resolved 1b HPS `tautau` |
| D (`ss_inviso`) | 6.9%–86.6% | 13.4%–93.1% | 13.4%, resolved 2b HPS `etau` | 93.1%, resolved 1b HPS `tautau` |

The subtraction is substantial and category/channel dependent. In particular,
some low-statistics B regions have more simulated background than observed
data; they do not have a positive data-minus-MC QCD yield.

## M300 trial: resolved 2b HPS, tautau

This is the requested sample at
`cat_ZZ_EC90_resolved_2b_HPSTau`, feature `dnn_ZZbbtt_500bv_M300`, channel
`tautau`. Yields include underflow and overflow. Data and MC errors are
statistical; the purity uncertainty is first-order statistical propagation.

| Region | Data | Background MC | MC/data | QCD-purity proxy | M300 signal yield at 1 pb | Signal/data per pb |
|---|---:|---:|---:|---:|---:|---:|
| B (`ss_iso`) | 89 ± 9 | 36.07 ± 1.97 | 40.5% | 59.5% ± 4.8% | 1.36 | 1.53%/pb |
| C (`os_inviso`) | 2348 ± 48 | 1019.22 ± 10.10 | 43.4% | 56.6% ± 1.0% | 45.96 | 1.96%/pb |
| D (`ss_inviso`) | 1188 ± 34 | 315.20 ± 5.15 | 26.5% | 73.5% ± 0.9% | 1.84 | 0.154%/pb |

## Signal contamination

The method does **not** subtract signal from B, C, or D. The QCD helper
subtracts `background_names`; signal processes are stored separately as
`signal_names`. A real signal contribution in a control region would therefore
remain in data-minus-background and be treated as part of the QCD estimate.

For the resonant grid, the process for each mass hypothesis is normalized to
1 pb in the 2018 ZZ config. Among the low-mass hypotheses M200–M300, the largest
matched signal yield relative to data in each control region is:

| Region | Largest signal/data per pb | Category/channel/mass |
|---|---:|---|
| B | 1.53%/pb | resolved 2b HPS, `tautau`, M300 |
| C | 2.83%/pb | boosted bb HPS, `tautau`, M300 |
| D | 0.212%/pb | resolved 2b HPS, `tautau`, M280 |

These are expected yields for a 1 pb signal; multiply by the cross section being
tested in pb to estimate the signal-to-data fraction. They are not a correction
already applied to the QCD estimate. For the nominal SM `zz_sl_signal`, the
largest signal/data fractions across the scanned B/C/D points are 0.210% in B,
0.535% in C, and 0.0216% in D.

The full tables, including yields and statistical uncertainties for every
category, channel, feature, and region, are in
`resonant_control_regions.csv` and `sm_control_regions.csv`.
