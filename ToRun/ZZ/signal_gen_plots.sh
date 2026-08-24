# making gen level plots of signal with LHE & gen variables
# ZttHbb is more boosted than ZbbHtt


law run MergePrePlotWrapper --version prod_250315_fromPreproc_signal  --PreprocessRDF-version prod_250315 --MergePrePlot-skip-categorization --PrePlot-skip-categorization --config-name bul_${YEAR}_ZZ_v12 \
  --category-name base_selection   \
  --dataset-tags signal  --PrePlot-store-systematics False --PrePlot-weights-to-skip bTagweightReshape,bTagweightReshapeExtrapFactor,pdfWeight,scaleWeight \
  --region-names base \
  --PrePlot-feature-tags lhe,signal  --PrePlot-preplot-modules-file preplot_base 
law run FeaturePlot --version prod_250315_fromPreproc_signal --FeatureHistogram-from-merge-preplot  --config-name bul_${YEAR}_ZZ_v12 \
    --MergePrePlot-skip-categorization --PrePlot-store-systematics False --PrePlot-weights-to-skip bTagweightReshape,bTagweightReshapeExtrapFactor,pdfWeight,scaleWeight \
 --dataset-tags signal --category-name base_selection --region-name base --FeaturePlot-store-systematics False --FeatureHistogram-store-systematics False --FeaturePlot-plot-systematics False --FeatureHistogram-propagate-syst-qcd False \
 --feature-tags lhe,signal --process-group-name zz \
 --do-qcd False --FeaturePlot-save-png  


# ZH
law run FeaturePlot --version prod_250315_fromPreproc_signal --FeatureHistogram-from-merge-preplot --PreprocessRDF-version prod_250315 --config-name bul_${YEAR}_ZbbHtt_v12 \
    --MergePrePlot-skip-categorization --PrePlot-store-systematics False --PrePlot-weights-to-skip bTagweightReshape,bTagweightReshapeExtrapFactor,pdfWeight,scaleWeight --PrePlot-preplot-modules-file preplot_base  \
 --dataset-tags nonResSignal,resSignal --category-name base_selection --region-name base --FeaturePlot-store-systematics False --FeatureHistogram-store-systematics False --FeaturePlot-plot-systematics False --FeatureHistogram-propagate-syst-qcd False \
 --feature-tags lhe,signal --process-group-name all_signals \
 --do-qcd False --FeaturePlot-save-png  --workers 20
--process-group-name plot
--process-group-name zh_ztt_hbb_signal

