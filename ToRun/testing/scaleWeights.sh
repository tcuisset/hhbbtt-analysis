
etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso

law run MergePrePlotWrapper --version prod_250315_testScale/5  --MergeCategorization-version prod_250315_DNN0417 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names dy,dy_0j,dy_1j,dy_2j,dy_ptz1,dy_ptz2,dy_ptz3,dy_ptz4,dy_ptz5,dy_ptz6 \
  --category-names ZZ_EC90_resolved_2b_HPSTau  \
  --region-names tautau_os_iso \
  --PrePlot-feature-tags dnn_nonres --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True   --workers 30



law run FeatureHistogram --version prod_250315_testScale/5  --PrePlot-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --category-name ZZ_EC90_resolved_2b_HPSTau --region-name tautau_os_iso \
 --dataset-names dy,dy_0j,dy_1j,dy_2j,dy_ptz1,dy_ptz2,dy_ptz3,dy_ptz4,dy_ptz5,dy_ptz6  --FeatureHistogram-feature-tags dnn_nonres --FeatureHistogram-process-group-name datacard_zz \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd False --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --MergePrePlot-store-systematics True --FeatureHistogram-store-systematics True 

law run FeaturePlotWrapper --version prod_250315_testScale/4 --FeatureHistogram-from-merge-preplot   --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_2b_HPSTau --region-names tautau_os_iso --FeaturePlot-store-systematics True --FeatureHistogram-store-systematics True --FeaturePlot-plot-systematics True --FeatureHistogram-do-qcd False --FeatureHistogram-propagate-syst-qcd False \
 --FeaturePlot-dataset-names dy,dy_0j,dy_2j,dy_ptz1,dy_ptz2,dy_ptz3,dy_ptz4,dy_ptz5,dy_ptz6  \
 --FeaturePlot-process-group-name datacard_zz --FeaturePlot-do-qcd False --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-hide-data False  \
 --FeaturePlot-feature-names dnn_ZZbbtt_500bv    --FeaturePlot-merge-bins

# dnn_ZZbbtt_10b,dnn_ZZbbtt_30b


law run CreateDatacardsWrapper --version prod_250315_testScale/4 --config-name bul_${YEAR}_ZZ_v12  \
  --dataset-names dy --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_zz  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --CreateDatacards-store-systematics True --CreateDatacards-smooth-templates ratio \
 --FeatureHistogramRebin-hide-data False --FeatureHistogram-hide-data False --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZZbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10
