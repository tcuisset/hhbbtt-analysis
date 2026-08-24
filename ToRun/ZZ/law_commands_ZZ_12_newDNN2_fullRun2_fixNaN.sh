# BoostedTaus 5th prod (fix e-tau trigger)
# prod_250314 : fix etau trigger
# prod_250315 : tight DeepTauVsEle in etau channel + bjet eta cut fix for 2016
cd /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/frameworkJobs && source setup.sh
YEAR=2018

##############################################################################################################################################################################################
################################################################################################################## DNN 17/04
########################################################################################################################################################

####################################### categorization
law run CategorizationDNNBatchWrapper --version prod_250315_DNN0417_fixNaN --skip-dataset-tags nonDefault --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250315_fixNaN_skim5 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_fromSkim --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 5 --CategorizationDNNBatchRunner-parallel-jobs 30 --workers 30 --CategorizationDNNBatchRunner-ignore-submission

--skip-dataset-names data_mutau_c

law run MergeCategorizationWrapper --version prod_250315_DNN0417 --PreprocessRDF-version prod_250315  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_boosted_bb_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
 --skip-dataset-tags nonDefault \
  --workers 10
law run MergeCategorizationWrapper --version prod_250315_DNN0417 --PreprocessRDF-version prod_250315  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_boosted_bb_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --skip-dataset-tags nonDefault \
  --workers 30




##############################################################################################################################################################################################
################################################################################################################## hacking at datacards level to renorm
########################################################################################################################################################

for YEAR in 2018 2017 2016 2016_HIPM; do
law run CreateDatacardsWrapper --version prod_250315_DNN0417_nonResDatacards_v4b_smoothAbsolute --FeaturePlot-version prod_250315_DNN0417_nonResDatacards_v2 --FeatureHistogramRebin-version prod_250315_DNN0417_nonResDatacards_v2 --FeatureHistogram-version prod_250315_DNN0417_nonResDatacards_v2 --config-name bul_${YEAR}_ZZ_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_zz  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --CreateDatacards-store-systematics True --CreateDatacards-smooth-templates absolute \
 --FeatureHistogramRebin-hide-data False --FeatureHistogram-hide-data False --CreateDatacards-fix-nan --workers 5 &
done


for YEAR in 2018 2017 2016 2016_HIPM; do
law run CreateDatacardsWrapper --version prod_250315_DNN0417_nonResDatacards_v5 --FeaturePlot-version prod_250315_DNN0417_nonResDatacards_v5 --FeatureHistogramRebin-version prod_250315_DNN0417_nonResDatacards_v5 --FeatureHistogram-version prod_250315_DNN0417_nonResDatacards_v2 --config-name bul_${YEAR}_ZZ_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_zz  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --CreateDatacards-store-systematics True --CreateDatacards-smooth-templates ratio \
 --FeatureHistogramRebin-hide-data False --FeatureHistogram-hide-data False --CreateDatacards-fix-nan --workers 5 &
done