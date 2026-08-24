# BoostedTaus 5th prod (fix e-tau trigger)
# prod_250314 : fix etau trigger
# prod_250315 : tight DeepTauVsEle in etau channel + bjet eta cut fix for 2016
cd /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/frameworkJobs && source setup.sh
YEAR=2018

##############################################################################################################################################################################################
################################################################################################################## DNN 07/04
########################################################################################################################################################

####################################### categorization
law run CategorizationDNNBatchWrapper --version prod_250315_DNN0407 --skip-dataset-tags nonDefault --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr --CategorizationDNNBatchRunner-parallel-jobs 50 --CategorizationDNNBatchRunner-poll-interval 15 --CategorizationDNNBatchRunner-retries 1 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G' --workers 60

--skip-dataset-names data_mutau_c

law run MergeCategorizationWrapper --version prod_250315_DNN0407 --PreprocessRDF-version prod_250315  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_boosted_bb_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
 --skip-dataset-tags nonDefault \
  --workers 30


############## preplot


# no request_memory as it's automatic
# skipping resSignal !!!!
law run MergePrePlotWrapper --version prod_250315_DNN0407  --MergeCategorization-version prod_250315_DNN0407 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault,resSignal \
  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags base,cat,dnn_nonres --PrePlot-preplot-modules-file preplot \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 10  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9' \
  --workers 40





############################### plot
law run RunPlots --version prod_250315 --years 2017 --mode plot --PrePlot-version prod_250315 --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot 

law run FeatureHistogramWrapper --version prod_250315 --PrePlot-version prod_250315  --MergeCategorizationStats-version prod_250315 --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-feature-tags base,cat,dnn_nonres --FeatureHistogram-skip-dataset-tags nonDefault,resOnly,resSignal --FeatureHistogram-process-group-name zz \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --workers 4



# ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau
# plots non res
for CATEGORY in ZZ_EC90_boosted_bb_boostedTau ZZ_EC90_boosted_bb_HPSTau ZZ_EC90_resolved_1b_HPSTau ZZ_EC90_resolved_2b_HPSTau; do
./submit_condor.sh \
$(which law) run FeatureHistogramWrapper --version prod_250315 --PrePlot-version prod_250315  --MergeCategorizationStats-version prod_250315 --config-name bul_${YEAR}_ZZ_v12 \
 --category-names $CATEGORY --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-feature-tags base,cat,dnn_nonres --FeatureHistogram-skip-dataset-tags nonDefault,resOnly,resSignal --FeatureHistogram-process-group-name zz \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-from-merge-preplot --workers 8
done



law run FeaturePlotWrapper --version prod_250315 --FeatureHistogram-version prod_250315 --PrePlot-version prod_250315  --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeaturePlot-feature-tags base,cat --FeaturePlot-skip-feature-tags blind --FeaturePlot-skip-dataset-tags resOnly,resSignal  --FeaturePlot-process-group-name zz \
 --FeaturePlot-do-qcd  --FeaturePlot-save-png --FeaturePlot-normalize-signals --FeaturePlot-stack --FeaturePlot-hide-data False \
   --workers 5




########## datacards
# non resonant
# pilot (memory usgae=5.5G)
law run FeatureHistogramWrapper --version prod_250315_DNN0407_nonResDatacards_v1 --MergePrePlot-version prod_250315_DNN0407 --PrePlot-version prod_250315_DNN0407 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau --region-names etau_os_iso \
 --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-feature-tags dnn_nonres --FeatureHistogram-skip-feature-tags dnn_extra --FeatureHistogram-process-group-name datacard_zz \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --workers 5

law run FeatureHistogramWrapper --version prod_250315_DNN0407_nonResDatacards_v1 --MergePrePlot-version prod_250315_DNN0407 --PrePlot-version prod_250315_DNN0407 --PrePlot-no-run --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-feature-tags dnn_nonres --FeatureHistogram-process-group-name datacard_zz \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --workers 10



#
law run CreateDatacardsWrapper --version prod_250315_DNN0407_nonResDatacards_v1 --FeaturePlot-version prod_250315_DNN0407_nonResDatacards_v1 --FeatureHistogramRebin-version prod_250315_DNN0407_nonResDatacards_v1 --FeatureHistogram-version prod_250315_DNN0407_nonResDatacards_v1 --config-name bul_${YEAR}_ZZ_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_zz  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False \
 --FeatureHistogramRebin-hide-data False --FeatureHistogram-hide-data False \
 --make-plots --FeaturePlot-feature-names dnn_ZZbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --workers 10






########## testing blinding
REGION=tautau
CATEGORY=ZZ_EC90_resolved_2b_HPSTau
law run FeatureHistogramBlind --version prod_250315_DNN0407_nonResDatacards_v1_testBlind1 --FeatureHistogramRebin-version prod_250315_DNN0407_nonResDatacards_v1 --FeatureHistogram-version prod_250315_DNN0407_nonResDatacards_v1 --config-name bul_${YEAR}_ZZ_v12  \
 --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --feature-names dnn_ZZbbtt_500bv --process-group-name datacard_zz  --category-name $CATEGORY --region-name ${REGION}_os_iso --do-qcd True --propagate-syst-qcd False --hide-data False





 ##############################################################################################################################################################################################
 ################################################################################################################## DNN 10/04 (seperate resolved/boosted)
 ########################################################################################################################################################
 ####################################### categorization
# pilot
law run MergeCategorizationWrapper --version prod_250315_DNN0410  --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --category-names ZZ_EC90_boosted_bb_boostedTau --systematic-names central --MergeCategorization-from-DNN-inference True --dataset-names dy_ptz6

# 
# ,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution
law run CategorizationDNNBatchWrapper --version prod_250315_DNN0410 --skip-dataset-tags nonDefault,resSignal --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr --CategorizationDNNBatchRunner-parallel-jobs 50 --CategorizationDNNBatchRunner-poll-interval 15 --CategorizationDNNBatchRunner-retries 1 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=100,T3queue=short,WNTag=el9,request_memory=3.5G,request_disk=2G' --workers 60

law run CategorizationDNNBatchWrapper --version prod_250315_DNN0410 --skip-dataset-tags nonDefault,resSignal --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr --CategorizationDNNBatchRunner-parallel-jobs 50 --CategorizationDNNBatchRunner-poll-interval 15 --CategorizationDNNBatchRunner-retries 1 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=100,T3queue=short,WNTag=el9,request_memory=3.5G,request_disk=2G' --workers 60

law run MergeCategorizationWrapper --version prod_250315_DNN0410 --PreprocessRDF-version prod_250315  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --skip-dataset-tags nonDefault,resSignal \
  --workers 30


############## preplot


# no request_memory as it's automatic
# skipping resSignal !!!!
law run MergePrePlotWrapper --version prod_250315_DNN0410  --MergeCategorization-version prod_250315_DNN0410 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault,resSignal \
  --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_nonres --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics False \
  --workers 20
law run MergePrePlotWrapper --version prod_250315_DNN0410  --MergeCategorization-version prod_250315_DNN0410 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault,resSignal \
  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_nonres --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics False \
  --workers 20

############################### plot
# 
law run FeatureHistogramWrapper --version prod_250315_DNN0410_nonResDatacards_v1 --MergePrePlot-version prod_250315_DNN0410 --PrePlot-version prod_250315_DNN0410 --PrePlot-no-run --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-feature-tags dnn_nonres --FeatureHistogram-process-group-name datacard_zz \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --MergePrePlot-store-systematics False --FeatureHistogram-store-systematics False  --workers 10
law run FeatureHistogramWrapper --version prod_250315_DNN0410_nonResDatacards_v1 --MergePrePlot-version prod_250315_DNN0410 --PrePlot-version prod_250315_DNN0410 --PrePlot-no-run --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-feature-tags dnn_nonres --FeatureHistogram-process-group-name datacard_zz \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --MergePrePlot-store-systematics False --FeatureHistogram-store-systematics False  --workers 10

law run CreateDatacardsWrapper --version prod_250315_DNN0410_nonResDatacards_v1 --FeaturePlot-version prod_250315_DNN0410_nonResDatacards_v1 --FeatureHistogramRebin-version prod_250315_DNN0410_nonResDatacards_v1 --FeatureHistogram-version prod_250315_DNN0410_nonResDatacards_v1 --config-name bul_${YEAR}_ZZ_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_zz  --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --CreateDatacards-store-systematics False \
 --FeatureHistogramRebin-hide-data False --FeatureHistogram-hide-data False \
 --make-plots --FeaturePlot-feature-names dnn_ZZbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics False --workers 10
law run CreateDatacardsWrapper --version prod_250315_DNN0410_nonResDatacards_v1 --FeaturePlot-version prod_250315_DNN0410_nonResDatacards_v1 --FeatureHistogramRebin-version prod_250315_DNN0410_nonResDatacards_v1 --FeatureHistogram-version prod_250315_DNN0410_nonResDatacards_v1 --config-name bul_${YEAR}_ZZ_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_zz  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --CreateDatacards-store-systematics False \
 --FeatureHistogramRebin-hide-data False --FeatureHistogram-hide-data False \
 --make-plots --FeaturePlot-feature-names dnn_ZZbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics False --workers 10




