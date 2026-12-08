# Run this command block from framework9; campaign recipes are documentation.
# 2018, resolved 1b HPS taus, both mutau and tautau, nominal shapes only.
# Reuse the complete cat-feature PrePlot production (including observed data).
# No ntuple processing is allowed: PrePlot-no-run guards missing inputs.
source setup.sh

# The os_iso tasks also produce ss_iso, os_inviso and ss_inviso with do_qcd=False.
# datacard_res_auto groups the backgrounds by category. Excluding resSignal and
# XToYY removes BSM signals; nonResOnly removes the duplicate ZZ signal dataset.
# The SM ZZ->bbtautau contribution remains in vv_v through dataset zz_bbtt.
law run FeatureHistogramWrapper --version thesis_abcd_261112 \
 --MergePrePlot-version prod_260830c_catPlot --PrePlot-no-run \
 --config-name bul_2018_ZZ_v12 \
 --category-names ZZ_EC90_resolved_1b_HPSTau \
 --region-names mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonDefault,badWjets,nonResOnly,resSignal,XToYY,met \
 --FeatureHistogram-process-group-name datacard_res_auto \
 --FeatureHistogram-feature-names Ztt_mass,Ztt_pt,Zbb_mass \
 --FeatureHistogram-from-merge-preplot True --FeatureHistogram-hide-data False \
 --FeatureHistogram-store-systematics False --FeatureHistogram-do-qcd True \
 --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin False \
 --workers 8
