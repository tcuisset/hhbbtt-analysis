law run MergePrePlotWrapper --version prod_250516_fixEC_v4_evenOnly  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags limited,hpsData \
  --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_evenEvents_os_iso,mutau_evenEvents_os_iso,tautau_evenEvents_os_iso,etau_oddEvents_os_iso,mutau_oddEvents_os_iso,tautau_oddEvents_os_iso  \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics False --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=100' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 10 \
  --workers 10 --PrePlot-parallel-jobs 3

law run FeatureHistogramWrapper --version prod_250516_fixEC_v4_evenOnly --MergePrePlot-version prod_250516_fixEC_v4_evenOnly --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_evenEvents_os_iso,mutau_evenEvents_os_iso,tautau_evenEvents_os_iso,etau_oddEvents_os_iso,mutau_oddEvents_os_iso,tautau_oddEvents_os_iso  \
 --FeatureHistogram-dataset-tags limited,hpsData  --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True \
  --FeatureHistogram-store-systematics False --workers 3




law run FeaturePlotWrapper --version prod_250516_fixEC_v4_evenOnly --FeatureHistogram-version prod_250516_fixEC_v4_evenOnly --MergePrePlot-version prod_250516_fixEC_v4_evenOnly  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_evenEvents_os_iso,mutau_evenEvents_os_iso,tautau_evenEvents_os_iso,etau_oddEvents_os_iso,mutau_oddEvents_os_iso,tautau_oddEvents_os_iso  \
 --FeaturePlot-dataset-tags limited,hpsData  --FeaturePlot-feature-tags dnn_res_500bv   --FeaturePlot-process-group-name datacard_res_auto \
 --FeaturePlot-hide-data False --FeaturePlot-do-qcd False  --FeaturePlot-save-png --FeaturePlot-equal-bin-width  --FeaturePlot-stack --FeaturePlot-log-y --FeatureHistogram-pre-rebin \
  --FeaturePlot-store-systematics False --FeaturePlot-plot-systematics False  --workers 5



############## SWAPPING DNN AROUND
law run CategorizationDNNBatchWrapper --version prod_250516_swapDNN --dataset-tags limited,hpsData --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250516 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --systematic-names central --CategorizationDNNBatchRunner-branch-chunking 5 \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 3 --CategorizationDNNBatchRunner-parallel-jobs 15 --workers 20

law run MergeCategorizationWrapper --version prod_250516_swapDNN --PreprocessRDF-version prod_250516  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --dataset-tags limited,hpsData  \
  --workers 10

# test
law run MergeCategorizationWrapper --version prod_250516_swapDNN_test --PreprocessRDF-version prod_250516  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_EC90_resolved_2b_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --dataset-names data_etau_a \
  --workers 10




law run MergePrePlotWrapper --version prod_250516_swapDNN  --MergeCategorization-version prod_250516_swapDNN --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags limited,hpsData \
  --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_evenEvents_os_iso,mutau_evenEvents_os_iso,tautau_evenEvents_os_iso,etau_oddEvents_os_iso,mutau_oddEvents_os_iso,tautau_oddEvents_os_iso,etau_os_iso,mutau_os_iso,tautau_os_iso  \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics False --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 1  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=100' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 10 \
  --workers 10 --PrePlot-parallel-jobs 3

law run FeatureHistogramWrapper --version prod_250516_swapDNN --MergePrePlot-version prod_250516_swapDNN --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_evenEvents_os_iso,mutau_evenEvents_os_iso,tautau_evenEvents_os_iso,etau_oddEvents_os_iso,mutau_oddEvents_os_iso,tautau_oddEvents_os_iso,etau_os_iso,mutau_os_iso,tautau_os_iso  \
 --FeatureHistogram-dataset-tags limited,hpsData  --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True \
  --FeatureHistogram-store-systematics False --workers 3




law run FeaturePlotWrapper --version prod_250516_swapDNN --FeatureHistogram-version prod_250516_swapDNN --MergePrePlot-version prod_250516_swapDNN  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_evenEvents_os_iso,mutau_evenEvents_os_iso,tautau_evenEvents_os_iso,etau_oddEvents_os_iso,mutau_oddEvents_os_iso,tautau_oddEvents_os_iso,etau_os_iso,mutau_os_iso,tautau_os_iso  \
 --FeaturePlot-dataset-tags limited,hpsData  --FeaturePlot-feature-tags dnn_res_500bv   --FeaturePlot-process-group-name datacard_res_auto \
 --FeaturePlot-hide-data False --FeaturePlot-do-qcd False  --FeaturePlot-save-png --FeaturePlot-equal-bin-width  --FeaturePlot-stack --FeaturePlot-log-y --FeatureHistogram-pre-rebin \
  --FeaturePlot-store-systematics False --FeaturePlot-plot-systematics False  --workers 5


################# plotting M(ZZ)
# /grid_mnt/data__data.polcms/cms/cuisset/cmt/FeatureHistogram/bul_2018_ZZ_v12/cat_ZZ_EC90_resolved_2b_HPSTau/prod_250516_fixEC_dnnRes_v17/root/dnn_ZZbbtt_500bv_M200__etau_os_iso__pg_datacard_res_auto__qcd__prerebin.root
law run FeatureHistogramWrapper --version prod_250516_fixEC_dnnRes_v17 --MergePrePlot-version prod_250516_fixEC_v4 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso   \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets  --FeatureHistogram-feature-tags mass_cards  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd  --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True \
  --FeatureHistogram-store-systematics False --workers 10

law run FeaturePlotWrapper --version prod_250516_fixEC_dnnRes_v17 --FeatureHistogram-version prod_250516_fixEC_dnnRes_v17  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeaturePlot-skip-dataset-tags nonResOnly,nonDefault,badWjets,signal  --FeaturePlot-feature-tags mass_cards   --FeaturePlot-process-group-name datacard_res_auto \
 --FeaturePlot-hide-data False --FeaturePlot-do-qcd   --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-log-y --FeatureHistogram-pre-rebin \
  --FeaturePlot-store-systematics False --FeaturePlot-plot-systematics False  --workers 5



######### plotting stuff
law run MergePrePlotWrapper --version prod_250516_plotChecks  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags limited,hpsData \
  --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso  \
  --PrePlot-feature-tags mass_cards,cat,dnnInput,base --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics False  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 1  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=-5,request_memory=3G' --PrePlotWrapper-auto-request-memory False --PrePlot-tasks-per-job 10 \
  --workers 20 --PrePlot-parallel-jobs 5

law run FeatureHistogramWrapper --version prod_250516_plotChecks --MergePrePlot-version prod_250516_plotChecks --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso   \
 --FeatureHistogram-dataset-tags limited,hpsData  --FeatureHistogram-feature-tags cat,dnnInput,base  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd False  --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin False --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True \
  --FeatureHistogram-store-systematics False --workers 10
law run FeaturePlotWrapper --version prod_250516_plotChecks --FeatureHistogram-version prod_250516_plotChecks  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeaturePlot-dataset-tags limited,hpsData   --FeaturePlot-feature-tags cat,base   --FeaturePlot-process-group-name datacard_res_auto \
 --FeaturePlot-hide-data False --FeaturePlot-do-qcd False  --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-log-y --FeatureHistogram-pre-rebin False \
  --FeaturePlot-store-systematics False --FeaturePlot-plot-systematics False  --workers 5

law run FeatureHistogramWrapper --version prod_250516_plotChecks --MergePrePlot-version prod_250516_plotChecks --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso   \
 --FeatureHistogram-dataset-tags limited,hpsData  --FeatureHistogram-feature-tags mass_cards  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd False  --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin True --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True \
  --FeatureHistogram-store-systematics False --workers 10
law run FeaturePlotWrapper --version prod_250516_plotChecks --FeatureHistogram-version prod_250516_plotChecks  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeaturePlot-dataset-tags limited,hpsData   --FeaturePlot-feature-tags mass_cards   --FeaturePlot-process-group-name datacard_res_auto \
 --FeaturePlot-hide-data False --FeaturePlot-do-qcd False  --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-log-y --FeatureHistogram-pre-rebin True \
  --FeaturePlot-store-systematics False --FeaturePlot-plot-systematics False  --workers 5




########################################" PREPROCESS WITH EMU"
# testing
law run PreprocessRDFWrapper --version prod_251001 --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names dy_2j --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central

law run PreprocessRDFWrapper --version prod_251001 --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags hpsData,limited --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central \
  --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 5  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-20,T3queue=short,WNTag=el9,request_memory=4G' \
  --PreprocessRDF-retries 0 --PreprocessRDF-parallel-jobs 50 --workers 40 --PreprocessRDF-tasks-per-job 3 --PreprocessRDF-ignore-submission



law run CategorizationDNNBatchWrapper --version prod_251001 --dataset-tags limited,hpsData --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_251001 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_ttbar_CR --systematic-names central --CategorizationDNNBatchRunner-branch-chunking 5 \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 3 --CategorizationDNNBatchRunner-parallel-jobs 15 --workers 20

law run CategorizationDNNBatchWrapper --version prod_251001 --dataset-tags limited,hpsData --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_251001 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_ttbar_boosted_CR --systematic-names central --CategorizationDNNBatchRunner-branch-chunking 5 \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 3 --CategorizationDNNBatchRunner-parallel-jobs 15 --workers 20

law run MergeCategorizationWrapper --version prod_251001 --PreprocessRDF-version prod_251001  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_ttbar_CR,ZZ_ttbar_boosted_CR  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --dataset-tags limited,hpsData  \
  --workers 10

# test
law run MergeCategorizationWrapper --version prod_251001_test --PreprocessRDF-version prod_251001  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_ttbar_CR  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --dataset-names data_etau_a \
  --workers 10


## tresing HHKinFit resolution

law run CategorizationDNNBatchWrapper --version prod_251001_kinfit_fixResolutionData --dataset-tags hpsData --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_251001 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_ttbar_CR --systematic-names central --CategorizationDNNBatchRunner-branch-chunking 1 \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 2 --CategorizationDNNBatchRunner-parallel-jobs 40 --workers 20
law run MergeCategorizationWrapper --version prod_251001_kinfit_fixResolutionData --PreprocessRDF-version prod_251001  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_ttbar_CR  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --dataset-tags hpsData  \
  --workers 5

law run CategorizationDNNBatchWrapper --version prod_250516_kinfit_fixResolutionData --dataset-tags hpsData --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250516 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --systematic-names central --CategorizationDNNBatchRunner-branch-chunking 1 \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 3 --CategorizationDNNBatchRunner-parallel-jobs 30  --workers 20
law run MergeCategorizationWrapper --version prod_250516_kinfit_fixResolutionData --PreprocessRDF-version prod_250516  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --dataset-tags hpsData  \
  --workers 10



law run MergePrePlotWrapper --version prod_250516_kinfit_fixResolutionData_v5  --MergeCategorization-version prod_250516_kinfit_fixResolutionData --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags hpsData --skip-dataset-tags nonDefault \
  --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 40 --PrePlot-parallel-jobs 5


###### linking non-data(they did not change) after running hpsData!!!!
# /grid_mnt/data__data.polcms/cms/cuisset/cmt/MergeCategorization/bul_2018_ZZ_v12/dy_ptz5/cat_ZZ_EC90_resolved_2b_HPSTau/prod_250516

for process_dir in /data_CMS/cms/cuisset/cmt/*PrePlot/bul_${YEAR}_ZZ_v12/*; do
  for category in cat_ZZ_EC90_resolved_2b_HPSTau cat_ZZ_EC90_resolved_1b_HPSTau cat_ZZ_EC90_boosted_bb_boostedTau cat_ZZ_EC90_boosted_bb_HPSTau; do
        cd $process_dir
        if [ -d $category ]; then
          if [ ! -d $category/prod_250516_kinfit_fixResolutionData_v5 ]; then
            
            cd $category
            echo "Linking in " $(pwd) 
              ln -s prod_250516_fixEC_v4 prod_250516_kinfit_fixResolutionData_v5
          else 
              echo "Skipping already existing " $process_dir/$category 
          fi
        fi
  done 
done


law run FeatureHistogramWrapper --version prod_250516_fixEC_dnnRes_v18 --MergePrePlot-version prod_250516_kinfit_fixResolutionData_v5 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 6

law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio --CreateDatacards-float-bkg-norm-boosted 2016  --version prod_250516_fixEC_dnnRes_v45_cards_v45_smooth_floatBoosted --version-template prod_250516_fixEC_dnnRes_v45_cards_v45_smooth_floatBoosted/M__MASS__ --FeatureHistogram-version prod_250516_fixEC_dnnRes_v18 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000  \
  --feature-names-template dnn_ZZbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --FeatureHistogram-pre-rebin  --CreateDatacards-merge-bins False --FeaturePlot-merge-bins False --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True  --FeatureHistogram-hide-data False --FeaturePlot-hide-data False \
 --CreateDatacards-do-qcd --FeatureHistogram-do-qcd --FeaturePlot-do-qcd  --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False --CreateDatacards-qcd-uncertainty-poisson --FeatureHistogram-qcd-uncertainty-poisson --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot   --workers 5 \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_res_auto \
  --FeaturePlot-blinded False --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png  --FeaturePlot-log-y True  --workers 8






############################## control plots ZZ_ttbar_boosted_CR

law run MergePrePlotWrapper --version prod_251001_noSysts_v2  --MergeCategorization-version prod_251001 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags hpsData,limited --skip-dataset-tags nonDefault \
  --category-names ZZ_ttbar_boosted_CR  \
  --region-names emu_pnet_os \
  --PrePlot-feature-tags base,cat,dnnInput --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics False --workers 5 \
  --workers 20


law run FeaturePlot --version prod_251001_noSysts_v2 --MergePrePlot-version prod_251001_noSysts_v2 --FeatureHistogram-from-merge-preplot --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags hpsData,limited --skip-dataset-tags nonDefault \
 --category-name ZZ_ttbar_boosted_CR --region-name emu_pnet_os \
 --feature-tags base,cat,dnnInput --process-group-name zz \
 --FeaturePlot-do-qcd False  --FeaturePlot-save-png --FeaturePlot-stack --FeaturePlot-hide-data False --plot-systematics False --store-systematics False  \
   --workers 5







############################## ZZ_boosted_bb_boostedTau_loose
law run CategorizationDNNBatchWrapper --version prod_250516 --dataset-tags limited,met,resLimited --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250516 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_boosted_bb_boostedTau_loose --systematic-names central --CategorizationDNNBatchRunner-branch-chunking 1 \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=short,WNTag=el9,request_memory=3.5G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 3 --CategorizationDNNBatchRunner-parallel-jobs 30 --workers 20

law run MergeCategorizationWrapper --version prod_250516 --PreprocessRDF-version prod_250516  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_boosted_bb_boostedTau_loose  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --dataset-tags limited,met,resLimited  \
  --workers 10

law run MergePrePlotWrapper --version prod_250516_noSysts  --MergeCategorization-version prod_250516 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags met,limited --skip-dataset-tags nonDefault \
  --category-names ZZ_boosted_bb_boostedTau_loose  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso \
  --PrePlot-feature-tags base,cat,dnnInput --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics False --workers 5 \
  --workers 20


law run FeaturePlot --version prod_250516_noSysts --MergePrePlot-version prod_250516_noSysts --FeatureHistogram-from-merge-preplot --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags met,limited --skip-dataset-tags nonDefault \
 --category-name ZZ_boosted_bb_boostedTau_loose --region-name mutau_os_iso \
 --feature-tags base,cat,dnnInput --process-group-name zz \
 --FeaturePlot-do-qcd True --FeatureHistogram-propagate-syst-qcd False --FeaturePlot-save-png --FeaturePlot-stack --FeaturePlot-hide-data False --plot-systematics False --store-systematics False  \
   --workers 5

