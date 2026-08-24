

#
law run MergePrePlotWrapper --version prod_250315_metnomu/base1 --MergeCategorization-version prod_250315  --PreprocessRDF-no-run --Categorization-no-run --config-name bul_${YEAR}_ZZ_v12 \
  --category-name boostedTau_CR \
  --skip-dataset-tags resSignal,hpsData  --PrePlot-store-systematics False \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags met --PrePlot-preplot-modules-file preplot_metnomu \
    --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr --PrePlot-tasks-per-job 3 --PrePlot-poll-interval 1  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=0,T3queue=short,WNTag=el9,request_memory=2G' --workers 50

law run FeaturePlotWrapper --version prod_250315_metnomu/base1p1 --MergePrePlot-version prod_250315_metnomu/base1 --FeatureHistogram-from-merge-preplot  --config-name bul_2018_ZZ_v12 \
 --category-names boostedTau_CR --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeaturePlot-store-systematics False --FeatureHistogram-store-systematics False --FeaturePlot-plot-systematics False --FeatureHistogram-propagate-syst-qcd False \
 --FeaturePlot-feature-tags met --FeaturePlot-skip-dataset-tags resOnly,resSignal,hpsData --FeaturePlot-process-group-name zz \
 --FeaturePlot-do-qcd True --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-hide-data False \
   --workers 10

law run MergePrePlotWrapper  --PrePlot-weights-to-skip trigSF --version prod_250315_metnomu/noTrigSF1 --MergeCategorization-version prod_250315  --PreprocessRDF-no-run --Categorization-no-run --config-name bul_${YEAR}_ZZ_v12 \
  --category-name boostedTau_CR \
  --skip-dataset-tags resSignal,hpsData  --PrePlot-store-systematics False \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags met --PrePlot-preplot-modules-file preplot_metnomu \
    --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr --PrePlot-tasks-per-job 5 --PrePlot-poll-interval 1  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=0,T3queue=short,WNTag=el9,request_memory=2G' --workers 30


law run FeaturePlotWrapper --PrePlot-weights-to-skip trigSF --version prod_250315_metnomu/noTrigSF1p1 --MergePrePlot-version prod_250315_metnomu/noTrigSF1 --FeatureHistogram-from-merge-preplot  --config-name bul_2018_ZZ_v12 \
 --category-names boostedTau_CR --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeaturePlot-store-systematics False --FeatureHistogram-store-systematics False --FeaturePlot-plot-systematics False --FeatureHistogram-propagate-syst-qcd False \
 --FeaturePlot-feature-tags met --FeaturePlot-skip-dataset-tags resOnly,resSignal,hpsData --FeaturePlot-process-group-name zz \
 --FeaturePlot-do-qcd True --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-hide-data False \
   --workers 10





################# from prod_250516
law run MergeCategorizationWrapper --version prod_250516 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  --config-name bul_2018_ZZ_v12 \
 --MergeCategorization-from-DNN-inference False --skip-dataset-tags nonDefault,hpsData \
  --category-names boostedTau_CR  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
   --Categorization-workflow htcondor --Categorization-htcondor-scheduler llrt3condor.in2p3.fr --Categorization-poll-interval 5  --Categorization-retries 0 --Categorization-tasks-per-job 4 --Categorization-avoid-vms False \
 --Categorization-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=10,T3queue=short,WNTag=el9,request_memory=2G' --workers 50

law run MergePrePlotWrapper --version prod_250316_metnomu/base2 --MergeCategorization-version prod_250516  --PreprocessRDF-no-run --Categorization-no-run --config-name bul_${YEAR}_ZZ_v12 \
  --category-name boostedTau_CR \
  --skip-dataset-tags resSignal,hpsData,nonDefault  --PrePlot-store-systematics False \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags met --PrePlot-preplot-modules-file preplot_fix_met \
    --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr --PrePlot-tasks-per-job 3 --PrePlot-poll-interval 1  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=0,T3queue=short,WNTag=el9,request_memory=2G' --workers 50

# --PrePlot-weights-to-skip trigSF
law run FeaturePlotWrapper  --version prod_250316_metnomu/base2 --MergePrePlot-version prod_250316_metnomu/base2 --FeatureHistogram-from-merge-preplot  --config-name bul_2018_ZZ_v12 \
 --category-names boostedTau_CR --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeaturePlot-store-systematics False --FeatureHistogram-store-systematics False --FeaturePlot-plot-systematics False --FeatureHistogram-propagate-syst-qcd False \
 --FeaturePlot-feature-tags met --FeaturePlot-skip-dataset-tags resOnly,resSignal,hpsData --FeaturePlot-process-group-name zz \
 --FeaturePlot-do-qcd True --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-hide-data False \
   --workers 10




law run MergePrePlotWrapper --version prod_250316_metnomu/base3 --MergeCategorization-version prod_250516  --PreprocessRDF-no-run --Categorization-no-run --config-name bul_${YEAR}_ZZ_v12 \
  --category-name boostedTau_CR \
  --skip-dataset-tags resSignal,hpsData,nonDefault  --PrePlot-store-systematics False \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags met --PrePlot-preplot-modules-file preplot_fix_met \
    --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr --PrePlot-tasks-per-job 3 --PrePlot-poll-interval 1  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=0,T3queue=short,WNTag=el9,request_memory=2G' --workers 50

# 
law run FeaturePlotWrapper  --version prod_250316_metnomu/base3 --MergePrePlot-version prod_250316_metnomu/base3 --FeatureHistogram-from-merge-preplot  --config-name bul_2018_ZZ_v12 \
 --category-names boostedTau_CR --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeaturePlot-store-systematics False --FeatureHistogram-store-systematics False --FeaturePlot-plot-systematics False --FeatureHistogram-propagate-syst-qcd False \
 --FeaturePlot-feature-tags met --FeaturePlot-skip-dataset-tags resOnly,resSignal,hpsData --FeaturePlot-process-group-name zz \
 --FeaturePlot-do-qcd True --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-hide-data False \
   --workers 10





law run MergePrePlotWrapper --PrePlot-weights-to-skip trigSF_KLUB_MET --version prod_250316_metnomu/noTrigSF3 --MergeCategorization-version prod_250516  --PreprocessRDF-no-run --Categorization-no-run --config-name bul_${YEAR}_ZZ_v12 \
  --category-name boostedTau_CR \
  --skip-dataset-tags resSignal,hpsData,nonDefault  --PrePlot-store-systematics False \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags met --PrePlot-preplot-modules-file preplot_fix_met \
    --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr --PrePlot-tasks-per-job 3 --PrePlot-poll-interval 1  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=0,T3queue=short,WNTag=el9,request_memory=2G' --workers 50

# --PrePlot-weights-to-skip trigSF
law run FeaturePlotWrapper  --PrePlot-weights-to-skip trigSF_KLUB_MET --version prod_250316_metnomu/noTrigSF3 --MergePrePlot-version prod_250316_metnomu/noTrigSF3 --FeatureHistogram-from-merge-preplot  --config-name bul_2018_ZZ_v12 \
 --category-names boostedTau_CR --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeaturePlot-store-systematics False --FeatureHistogram-store-systematics False --FeaturePlot-plot-systematics False --FeatureHistogram-propagate-syst-qcd False \
 --FeaturePlot-feature-tags met --FeaturePlot-skip-dataset-tags resOnly,resSignal,hpsData --FeaturePlot-process-group-name zz \
 --FeaturePlot-do-qcd True --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-hide-data False \
   --workers 10
