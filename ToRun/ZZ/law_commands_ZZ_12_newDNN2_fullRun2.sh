# BoostedTaus 5th prod (fix e-tau trigger)
# prod_250314 : fix etau trigger
# prod_250315 : tight DeepTauVsEle in etau channel + bjet eta cut fix for 2016
cd /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/frameworkJobs && source setup.sh
YEAR=2018

##############################################################################################################################################################################################
################################################################################################################## DNN 17/04
########################################################################################################################################################

####################################### categorization
law run CategorizationDNNBatchWrapper --version prod_250315_DNN0417 --skip-dataset-tags nonDefault --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 15 --CategorizationDNNBatchRunner-parallel-jobs 30 --workers 10

--skip-dataset-names data_mutau_c

law run MergeCategorizationWrapper --version prod_250315_DNN0417 --PreprocessRDF-version prod_250315  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_boosted_bb_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
 --skip-dataset-tags nonDefault \
  --workers 10
law run MergeCategorizationWrapper --version prod_250315_DNN0417_fixMergeCat --JoinDNNInference-version prod_250315_DNN0417  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run  \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_boosted_bb_HPSTau   \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
 --skip-dataset-tags nonDefault \
  --workers 20

#debugging
law run CategorizationDNNBatchWrapper --version prod_250315_DNN0417_fixMergeCat2 --skip-dataset-tags nonDefault --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_resolved_2b_HPSTau --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
  --dataset-names tth_tautau --workers 30

law run CategorizationWrapper --version prod_250315_DNN0417_fixMergeCat3 --skip-dataset-tags nonDefault --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --category-names ZZ_EC90_resolved_2b_HPSTau --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
  --dataset-names tth_tautau --workers 30
law run MergeCategorizationWrapper --version prod_250315_DNN0417_fixMergeCat2 --JoinDNNInference-version prod_250315_DNN0417  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run  \
 --category-names ZZ_EC90_resolved_2b_HPSTau   \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
 --dataset-names tth_tautau \
  --workers 20

## ZbbHtt
# from skim
law run CategorizationDNNBatchWrapper --version prod_250315_DNN0417 --skip-dataset-tags nonDefault --config-name bul_${YEAR}_ZbbHtt_v12 \
 --PreprocessRDF-version prod_250315_skim5 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_fromSkim --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'priority=10,include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 10 --CategorizationDNNBatchRunner-parallel-jobs 30 --workers 20 --CategorizationDNNBatchRunner-ignore-submission
law run MergeCategorizationWrapper --version prod_250315_DNN0417 --PreprocessRDF-version prod_250315_skim5  --config-name bul_${YEAR}_ZbbHtt_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_fromSkim --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
 --skip-dataset-tags nonDefault \
  --workers 10
# not from skim
law run CategorizationDNNBatchWrapper --version prod_250315_DNN0417 --skip-dataset-tags nonDefault --config-name bul_${YEAR}_ZbbHtt_v12 \
 --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G,priority=10' --CategorizationDNNBatchRunner-poll-interval 10 --CategorizationDNNBatchRunner-parallel-jobs 30 --workers 15 --CategorizationDNNBatchRunner-ignore-submission



## ZttHbb
# from skim
law run CategorizationDNNBatchWrapper --version prod_250315_DNN0417 --skip-dataset-tags nonDefault --config-name bul_${YEAR}_ZttHbb_v12 \
 --PreprocessRDF-version prod_250315_skim5 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_fromSkim --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'priority=-10,include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 10 --CategorizationDNNBatchRunner-parallel-jobs 30 --workers 10 --CategorizationDNNBatchRunner-ignore-submission
law run MergeCategorizationWrapper --version prod_250315_DNN0417 --PreprocessRDF-version prod_250315  --config-name bul_${YEAR}_ZttHbb_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_fromSkim --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
 --skip-dataset-tags nonDefault \
  --workers 10

############## preplot


# no request_memory as it's automatic
# skipping resSignal !!!!
# 
law run MergePrePlotWrapper --version prod_250315_DNN0417_systs  --MergeCategorization-version prod_250315_DNN0417 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault,resSignal \
  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_nonres --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=2G' --PrePlotWrapper-auto-request-memory False \
  --workers 20
law run MergePrePlotWrapper --version prod_250315_DNN0417_fixMergeCat  --MergeCategorization-version prod_250315_DNN0417_fixMergeCat --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault,resSignal \
  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_nonres --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 3  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=2G' --PrePlotWrapper-auto-request-memory False \
  --workers 50
  

# ZbbHtt
law run MergePrePlotWrapper --version prod_250315_DNN0417_systs  --MergeCategorization-version prod_250315_DNN0417 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
 --skip-dataset-tags nonDefault,resSignal \
  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_nonres --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'priority=5,include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,request_memory=2G' --PrePlotWrapper-auto-request-memory False \
  --workers 15
# ZttHbb
law run MergePrePlotWrapper --version prod_250315_DNN0417_systs  --MergeCategorization-version prod_250315_DNN0417 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZttHbb_v12 \
 --skip-dataset-tags nonDefault,resSignal \
  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_nonres --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'priority=0,include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,request_memory=2G' --PrePlotWrapper-auto-request-memory False \
  --workers 15 --PrePlot-workflow local




############################### plot
# prod_250315_DNN0417_nonResDatacards_v2 cards have systs (v1 dont)
# prod_250315_DNN0417_nonResDatacards_v3 has JEC/JER smoothing
nonResDatacrds_v7 has fixed mergedcat
# ZZ_EC90_resolved_1b_HPSTau
## ZZ
law run FeatureHistogramWrapper --version prod_250315_DNN0417_nonResDatacards_v7 --MergePrePlot-version prod_250315_DNN0417_fixMergeCat --PrePlot-version prod_250315_DNN0417_fixMergeCat --PrePlot-no-run --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-feature-tags dnn_nonres --FeatureHistogram-process-group-name datacard_zz \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --MergePrePlot-store-systematics True --FeatureHistogram-store-systematics True  --workers 20

law run CreateDatacardsWrapper --version prod_250315_DNN0417_nonResDatacards_v7 --FeaturePlot-version prod_250315_DNN0417_nonResDatacards_v7 --FeatureHistogramRebin-version prod_250315_DNN0417_nonResDatacards_v7 --FeatureHistogram-version prod_250315_DNN0417_nonResDatacards_v7 --config-name bul_${YEAR}_ZZ_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_zz  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --CreateDatacards-store-systematics True --CreateDatacards-smooth-templates ratio \
 --FeatureHistogramRebin-hide-data False --FeatureHistogram-hide-data False --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZZbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10

# ZbbHtt
# datacard datacard_reduced
PG=datacard_reduced
law run FeatureHistogramWrapper --version prod_250315_DNN0417_nonResDatacards_v2 --MergePrePlot-version prod_250315_DNN0417_systs --PrePlot-version prod_250315_DNN0417_systs --PrePlot-no-run --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-feature-tags dnn_nonres --FeatureHistogram-process-group-name $PG \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --MergePrePlot-store-systematics True --FeatureHistogram-store-systematics True  --workers 5

law run CreateDatacardsWrapper --version prod_250315_DNN0417_nonResDatacards_v5 --FeaturePlot-version prod_250315_DNN0417_nonResDatacards_v5 --FeatureHistogramRebin-version prod_250315_DNN0417_nonResDatacards_v5 --FeatureHistogram-version prod_250315_DNN0417_nonResDatacards_v2 --config-name bul_${YEAR}_ZbbHtt_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZHbbtt_500bv \
 --CreateDatacards-process-group-name $PG  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-drop-secondary-signals 20  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --CreateDatacards-store-systematics True --CreateDatacards-smooth-templates ratio  \
 --FeatureHistogramRebin-hide-data False --FeatureHistogram-hide-data False --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZHbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name $PG \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10



## ZttHbb
# datacard datacard_reduced
PG=datacard
law run FeatureHistogramWrapper --version prod_250315_DNN0417_nonResDatacards_v2 --MergePrePlot-version prod_250315_DNN0417_systs --PrePlot-version prod_250315_DNN0417_systs --PrePlot-no-run --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZttHbb_v12 \
 --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-feature-tags dnn_nonres --FeatureHistogram-process-group-name $PG \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --MergePrePlot-store-systematics True --FeatureHistogram-store-systematics True  --workers 5

law run CreateDatacardsWrapper --version prod_250315_DNN0417_nonResDatacards_v5b --FeaturePlot-version prod_250315_DNN0417_nonResDatacards_v5b --FeatureHistogramRebin-version prod_250315_DNN0417_nonResDatacards_v5b --FeatureHistogram-version prod_250315_DNN0417_nonResDatacards_v2 --config-name bul_${YEAR}_ZttHbb_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZHbbtt_500bv \
 --CreateDatacards-process-group-name $PG  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-drop-secondary-signals 20  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --CreateDatacards-store-systematics True --CreateDatacards-smooth-templates ratio \
 --FeatureHistogramRebin-hide-data False --FeatureHistogram-hide-data False --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZHbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name $PG \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10







## testing

law run MergeCategorizationWrapper --version prod_250315_DNN0417_test3 --PreprocessRDF-version prod_250315_skim5  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_EC90_resolved_1b_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_fromSkim --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
 --dataset-names dy_0j \
  --workers 10
law run MergePrePlotWrapper --version prod_250315_DNN0417_test3  --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names dy_0j \
  --category-names ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_nonres --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True  \
  --workers 10

########################################################################################################################################################################################################################################################
############################################################## CONTROL REGION  ##########################################################################################################################################################################################
########################################################################################################################################################################################################################################################
# resolved CR
law run CategorizationDNNBatchWrapper --version prod_250315_DNN0417 --skip-dataset-tags nonDefault,resSignal --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250315_skim5 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_fromSkim --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_CR_resolved_b --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'priority=-10,include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.3G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 15 --CategorizationDNNBatchRunner-parallel-jobs 30 --workers 10 --CategorizationDNNBatchRunner-ignore-submission
law run CategorizationDNNBatchWrapper --version prod_250315_DNN0417 --skip-dataset-tags nonDefault,resSignal --config-name bul_${YEAR}_ZbbHtt_v12 \
 --PreprocessRDF-version prod_250315_skim5 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_fromSkim --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZbbHtt_EC90_CR_resolved_b --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'priority=-10,include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.3G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 15 --CategorizationDNNBatchRunner-parallel-jobs 30 --workers 20
law run CategorizationDNNBatchWrapper --version prod_250315_DNN0417 --skip-dataset-tags nonDefault,resSignal --config-name bul_${YEAR}_ZttHbb_v12 \
 --PreprocessRDF-version prod_250315_skim5 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_fromSkim --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZttHbb_EC90_CR_resolved_b --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'priority=-10,include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.3G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 5 --CategorizationDNNBatchRunner-parallel-jobs 30 --workers 20


# boosted CR (WiP)
law run CategorizationDNNBatchWrapper --version prod_250315_DNN0417 --skip-dataset-tags nonDefault,resSignal --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250315_skim5 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_fromSkim --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_CR_boosted_bb --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'priority=-10,include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.3G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 7 --CategorizationDNNBatchRunner-parallel-jobs 30 --workers 20 --CategorizationDNNBatchRunner-ignore-submission



# ZZ_EC90_CR_boosted_bb
law run MergePrePlotWrapper --version prod_250315_DNN0417  --MergeCategorization-version prod_250315_DNN0417 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault,resSignal \
  --category-names ZZ_EC90_CR_resolved_b  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_nonres,dnn_res_100b --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics False  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,request_memory=2G' --PrePlotWrapper-auto-request-memory False \
  --workers 40

law run MergePrePlotWrapper --version prod_250315_DNN0417  --MergeCategorization-version prod_250315_DNN0417 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
 --skip-dataset-tags nonDefault,resSignal \
  --category-names ZbbHtt_EC90_CR_resolved_b  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_nonres,dnn_res_100b --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics False  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,request_memory=2G' --PrePlotWrapper-auto-request-memory False \
  --workers 40
law run MergePrePlotWrapper --version prod_250315_DNN0417  --MergeCategorization-version prod_250315_DNN0417 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZttHbb_v12 \
 --skip-dataset-tags nonDefault,resSignal \
  --category-names ZttHbb_EC90_CR_resolved_b  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_nonres,dnn_res_100b --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics False  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,request_memory=2G' --PrePlotWrapper-auto-request-memory False \
  --workers 40


law run FeatureHistogramWrapper --version prod_250315_DNN0417   --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_CR_resolved_b --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeatureHistogram-store-systematics False \
 --FeatureHistogram-feature-tags dnn_nonres,dnn_res_100b --FeatureHistogram-skip-dataset-tags nonDefault,resOnly,resSignal --FeatureHistogram-process-group-name zz \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --workers 6

law run FeatureHistogramWrapper --version prod_250315_DNN0417   --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_EC90_CR_resolved_b --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeatureHistogram-store-systematics False \
 --FeatureHistogram-feature-tags dnn_nonres,dnn_res_100b --FeatureHistogram-skip-dataset-tags nonDefault,resOnly,resSignal --FeatureHistogram-process-group-name plot \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --workers 10
law run FeatureHistogramWrapper --version prod_250315_DNN0417   --config-name bul_${YEAR}_ZttHbb_v12 \
 --category-names ZttHbb_EC90_CR_resolved_b --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeatureHistogram-store-systematics False \
 --FeatureHistogram-feature-tags dnn_nonres,dnn_res_100b --FeatureHistogram-skip-dataset-tags nonDefault,resOnly,resSignal --FeatureHistogram-process-group-name plot \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --workers 10

# ZZ
law run FeaturePlotWrapper --version prod_250315_DNN0417 --FeatureHistogram-version prod_250315_DNN0417 --FeatureHistogram-from-merge-preplot --MergePrePlot-version prod_250315_DNN0417  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_CR_resolved_b --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeaturePlot-store-systematics False --FeatureHistogram-store-systematics False --FeaturePlot-plot-systematics False --FeatureHistogram-propagate-syst-qcd False \
 --FeaturePlot-skip-dataset-tags resOnly,nonDefault,resSignal,signal --FeaturePlot-process-group-name zz --FeaturePlot-do-qcd  --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-hide-data False --FeaturePlot-log-y \
 --FeaturePlot-feature-names dnn_ZZbbtt_10b,dnn_ZZbbtt_30b   
law run FeaturePlotWrapper --version prod_250315_DNN0417 --FeatureHistogram-version prod_250315_DNN0417 --FeatureHistogram-from-merge-preplot --MergePrePlot-version prod_250315_DNN0417  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_CR_resolved_b --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeaturePlot-store-systematics False --FeatureHistogram-store-systematics False --FeaturePlot-plot-systematics False --FeatureHistogram-propagate-syst-qcd False \
 --FeaturePlot-skip-dataset-tags resOnly,nonDefault,resSignal,signal --FeaturePlot-process-group-name zz --FeaturePlot-do-qcd  --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-hide-data False --FeaturePlot-log-y \
 --FeaturePlot-feature-tags dnn_res_100b  --FeaturePlot-rebin 10 --FeaturePlot-rebin 5

# ZbbHtt
law run FeaturePlotWrapper --version prod_250315_DNN0417 --FeatureHistogram-version prod_250315_DNN0417 --FeatureHistogram-from-merge-preplot --MergePrePlot-version prod_250315_DNN0417  --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_EC90_CR_resolved_b --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeaturePlot-store-systematics False --FeatureHistogram-store-systematics False --FeaturePlot-plot-systematics False --FeatureHistogram-propagate-syst-qcd False \
 --FeaturePlot-skip-dataset-tags resOnly,nonDefault,resSignal,signal --FeaturePlot-process-group-name plot --FeaturePlot-do-qcd  --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-hide-data False --FeaturePlot-log-y \
 --FeaturePlot-feature-names dnn_ZHbbtt_10b,dnn_ZHbbtt_30b   
law run FeaturePlotWrapper --version prod_250315_DNN0417 --FeatureHistogram-version prod_250315_DNN0417 --FeatureHistogram-from-merge-preplot --MergePrePlot-version prod_250315_DNN0417  --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_EC90_CR_resolved_b --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeaturePlot-store-systematics False --FeatureHistogram-store-systematics False --FeaturePlot-plot-systematics False --FeatureHistogram-propagate-syst-qcd False \
 --FeaturePlot-skip-dataset-tags resOnly,nonDefault,resSignal,signal --FeaturePlot-process-group-name plot --FeaturePlot-do-qcd  --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-hide-data False --FeaturePlot-log-y \
 --FeaturePlot-feature-tags dnn_res_100b  --FeaturePlot-rebin 10 --FeaturePlot-rebin 5

# ZttHbb
law run FeaturePlotWrapper --version prod_250315_DNN0417 --FeatureHistogram-version prod_250315_DNN0417 --FeatureHistogram-from-merge-preplot --MergePrePlot-version prod_250315_DNN0417  --config-name bul_${YEAR}_ZttHbb_v12 \
 --category-names ZttHbb_EC90_CR_resolved_b --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeaturePlot-store-systematics False --FeatureHistogram-store-systematics False --FeaturePlot-plot-systematics False --FeatureHistogram-propagate-syst-qcd False \
 --FeaturePlot-skip-dataset-tags resOnly,nonDefault,resSignal,signal --FeaturePlot-process-group-name plot --FeaturePlot-do-qcd  --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-hide-data False --FeaturePlot-log-y \
 --FeaturePlot-feature-names dnn_ZHbbtt_10b,dnn_ZHbbtt_30b   
law run FeaturePlotWrapper --version prod_250315_DNN0417 --FeatureHistogram-version prod_250315_DNN0417 --FeatureHistogram-from-merge-preplot --MergePrePlot-version prod_250315_DNN0417  --config-name bul_${YEAR}_ZttHbb_v12 \
 --category-names ZttHbb_EC90_CR_resolved_b --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeaturePlot-store-systematics False --FeatureHistogram-store-systematics False --FeaturePlot-plot-systematics False --FeatureHistogram-propagate-syst-qcd False \
 --FeaturePlot-skip-dataset-tags resOnly,nonDefault,resSignal,signal --FeaturePlot-process-group-name plot --FeaturePlot-do-qcd  --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-hide-data False --FeaturePlot-log-y \
 --FeaturePlot-feature-tags dnn_res_100b  --FeaturePlot-rebin 10 --FeaturePlot-rebin 5


# copy
python3 CopyPlots_DNN_CR.py  --year 2018,2017,2016,2016_HIPM --proc ZZ
python3 CopyPlots_DNN_CR.py  --year 2018 --proc ZbbHtt --var dnn_ZHbbtt --cats cat_ZbbHtt_EC90_CR_resolved_b --masses 0,500,1000,2000
python3 CopyPlots_DNN_CR.py  --year 2018 --proc ZttHbb --var dnn_ZHbbtt --cats cat_ZttHbb_EC90_CR_resolved_b --masses 0,500,1000,2000

 # testing qcdscale
 law run MergePrePlotWrapper --version prod_250315_DNN0417_systs_qcdScaleShapeOnly  --MergeCategorization-version prod_250315_DNN0417 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names tt_sl,tt_dl,tt_fh \
  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_nonres --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=2G' --PrePlotWrapper-auto-request-memory False \
  --workers 20