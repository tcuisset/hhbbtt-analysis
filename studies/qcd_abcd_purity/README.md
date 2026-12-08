# 2018 ZZ ABCD control-region subtraction study

This study uses the 2018 `bul_2018_ZZ_v12` FeatureHistogram outputs. The script
integrates each histogram including underflow and overflow, matching the
`IntegralAndError(0, nbins + 1)` yield convention in `FeatureHistogram.plot`.

For each region it reports the observed data yield, the aggregate simulated
background yield, the subtraction fraction
`MC background / data`, and the QCD-purity proxy
`(data - MC background) / data`. The proxy is an estimate based on the
background-only subtraction; it is not a truth-level QCD fraction and assumes
that any signal contribution to data is negligible. The reported uncertainties
are statistical only and use a first-order propagated error for the purity.

The matched resonant signal histogram is reported at the configured 1 pb
cross section, so `signal_to_data` is a fraction per pb and scales linearly with
the assumed signal cross section. For the SM feature, the script reports the
nominal `zz_sl_signal` prediction and its fraction of observed data.

## Run

Run from the framework repository after sourcing its environment. The default
store root is the 2018 ZZ FeatureHistogram directory; the campaign and process
group select a particular production. Feature patterns use shell-style
wildcards.

```bash
source setup.sh

# All available 500-bin variable-binned resonant mass features, categories,
# and channels in this campaign.
python studies/qcd_abcd_purity/analyze_control_regions.py \
  --campaign prod_250516_fixEC_dnnRes_v18 \
  --process-group datacard_res_auto \
  --features 'dnn_ZZbbtt_500bv_M*' \
  --output studies/qcd_abcd_purity/resonant_control_regions.csv

# The SM-trained nonresonant point. This campaign uses the SM-normalized
# zz_sl_signal process and the datacard_auto process group.
python studies/qcd_abcd_purity/analyze_control_regions.py \
  --campaign prod_250516_fixEC_dnnNonRes_v43 \
  --process-group datacard_auto \
  --features dnn_ZZbbtt_500bv \
  --signal-process zz_sl_signal \
  --output studies/qcd_abcd_purity/sm_control_regions.csv

# Referee-comment trial: M300, tautau, resolved two-b category.
python studies/qcd_abcd_purity/analyze_control_regions.py \
  --categories cat_ZZ_EC90_resolved_2b_HPSTau \
  --channels tautau \
  --campaign prod_250516_fixEC_dnnRes_v18 \
  --process-group datacard_res_auto \
  --features dnn_ZZbbtt_500bv_M300 \
  --output studies/qcd_abcd_purity/trial_resolved2b_tautau_M300.csv
```

The output contains A for context and B/C/D for the referee's requested
control-region comparison. Each row also carries the matching simulated signal
yield. A missing control-region file causes that feature/category/channel
point to be skipped and named on stderr.

## Signal subtraction in the implemented method

`FeatureHistogram.plot` builds the QCD estimate by subtracting histograms in
`self.background_names` from data. Processes in `self.signal_names` are kept
separate and are not subtracted in B, C, or D. Thus the method does not correct
for a real signal contribution in the control-region data. The per-pb resonant
and nominal-SM columns quantify the size of this possible effect; the
resonant values must be scaled to the cross section being tested.
