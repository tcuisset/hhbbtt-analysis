# TODO next prod
# fix MET/METNoMu cut






law run PreprocessRDFWrapper --version prod_251029 --category-name base_selection_fully_boosted --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags met,limitedBoostedTau,resSignal --dataset-names st_tw_antitop,st_tw_top,ttw_lnu,tt_ht600,tt_ht800,tt_ht1200 --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central \
  --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 15  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-30,T3queue=long,WNTag=el9,request_memory=4G' \
  --PreprocessRDF-retries 0 --PreprocessRDF-parallel-jobs 30 --workers 40 --PreprocessRDF-tasks-per-job 20


--systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution


law run PreprocessRDFWrapper --version prod_251029 --category-name base_selection_fully_boosted --config-name bul_${YEAR}_ZbbHtt_v12 \
 --dataset-tags resSignal --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central \
  --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 15  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-30,T3queue=long,WNTag=el9,request_memory=4G' \
  --PreprocessRDF-retries 0 --PreprocessRDF-parallel-jobs 30 --workers 40 --PreprocessRDF-tasks-per-job 20



law run CategorizationDNNBatchWrapper --version prod_251029  --dataset-tags met,limitedBoostedTau,resSignal --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_251029 --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_boosted_bb_boostedTau --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G'\
  --CategorizationDNNBatchRunner-poll-interval 2 --CategorizationDNNBatchRunner-parallel-jobs 30  --CategorizationDNNBatchRunner-branch-chunking 1 --workers 40 --CategorizationDNNBatchRunner-ignore-submission

law run MergeCategorizationWrapper --version prod_251029 --PreprocessRDF-version prod_251029  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_EC90_boosted_bb_boostedTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --dataset-tags met,limitedBoostedTau,resSignal  \
  --workers 5


### ZH 
law run CategorizationDNNBatchWrapper --version prod_251029  --dataset-tags met,limitedBoostedTau,resSignal --config-name bul_${YEAR}_ZbbHtt_v12 \
 --PreprocessRDF-version prod_251029 --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZbbHtt_OC90_boosted_bb_boostedTau --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G'\
  --CategorizationDNNBatchRunner-poll-interval 2 --CategorizationDNNBatchRunner-parallel-jobs 30  --CategorizationDNNBatchRunner-branch-chunking 1 --workers 40 --CategorizationDNNBatchRunner-ignore-submission


############ BoostedTau loose
law run CategorizationDNNBatchWrapper --version prod_251029  --dataset-tags met,limitedBoostedTau,resSignal --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_251029 --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_boosted_bb_boostedTau_loose --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G'\
  --CategorizationDNNBatchRunner-poll-interval 2 --CategorizationDNNBatchRunner-parallel-jobs 5  --CategorizationDNNBatchRunner-branch-chunking 1 --workers 40 

law run MergeCategorizationWrapper --version prod_251029 --PreprocessRDF-version prod_251029  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_boosted_bb_boostedTau_loose  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --dataset-tags met,limitedBoostedTau,resSignal  \
  --workers 5
law run MergeCategorizationWrapper --version prod_251029 --PreprocessRDF-version prod_251029  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_boosted_bb_boostedTau_loose  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --dataset-names tt_ht600,tt_ht800,tt_ht1200  \
  --workers 10




##############  prod_250516_v6 update fatjet pnet SF
## NOTE : the top pt reweight is probably not included in syst variated ntuples (jec tes etc) lead

law run PrePlot --version prod_251029_v1_test  --MergeCategorization-version prod_251029 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-name tt_sl \
  --category-name ZZ_EC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 15 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 40 --PrePlot-parallel-jobs 5

law run MergePrePlotWrapper --version prod_251029_v1  --MergeCategorization-version prod_251029 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags met,limitedBoostedTau,resSignal  \
  --category-names ZZ_EC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 1 \
  --workers 40 --PrePlot-parallel-jobs 5







######################################################################################################## resonant
# Making resonant datacards : 
# 1) usual PrePlot with everything (can be shared with regular plotting)
# 2) FeatureHistogram with datacard_zz_res_reduced, incl. all resonant samples & all DNN masses (as for some reason '--FeatureHistogram-dataset-names-after-skip NO_STR' does not work as it should)
# 3) FeatureHistogramRebin, separately for each mass. 
# 4) CreateDatacards, separately for each mass

# from prod_250516_fixEC_dnnRes_v6 uses prod_250516_fixEC_v3 (v5 uses prod_250516_fixEC_v2)
# from prod_250516_fixEC_dnnRes_v7 uses prod_250516_fixEC_v4 (remove signal QCDscale )
# prod_250516_fixEC_dnnNonRes_v9_smooth uses 
# prod_250516_fixEC_dnnRes_v14 has updated QCD method for very low yields in shape region as well as rebinning in FeatureHistogram before QCD estimation
# prod_250516_fixEC_dnnRes_v15 has new binning
# prod_250516_fixEC_dnnRes_v16 changed QCD shape region in resolved for ZH to ss_iso (instead of os_inviso) to get more stat in shape template
# prod_250516_fixEC_dnnRes_v17 minor update to QCD for very low yields (changing to half the up interval)
# prod_250516_fixEC_dnnRes_v18 uses prod_250516_kinfit_fixResolutionData_v5 : fix KinFit resolution
# prod_250516_fixEC_dnnRes_v19 bugged
# prod_250516_fixEC_dnnRes_v20 uses prod_250516_v6 and has limited dtaasets

law run FeatureHistogramWrapper --version prod_251029_v1 --MergePrePlot-version prod_251029_v1 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-dataset-tags limitedBoostedTau,met,resSignal --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 5



# ZZ --CreateDatacards-float-bkg-norm-boosted 2016 
law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio  --version prod_251029_v1_cards_v1_smooth --version-template prod_251029_v1_cards_v1_smooth/M__MASS__ --FeatureHistogram-version prod_251029_v1 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000  \
  --feature-names-template dnn_ZZbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-dataset-tags limitedBoostedTau,met,resSignal --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-dataset-tags limitedBoostedTau,met,resSignal --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZZ_EC90_boosted_bb_boostedTau  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --FeatureHistogram-pre-rebin  --CreateDatacards-merge-bins False --FeaturePlot-merge-bins False --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True  --FeatureHistogram-hide-data False --FeaturePlot-hide-data False \
 --CreateDatacards-do-qcd --FeatureHistogram-do-qcd --FeaturePlot-do-qcd  --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False --CreateDatacards-qcd-uncertainty-poisson --FeatureHistogram-qcd-uncertainty-poisson --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot   --workers 5 \
 --make-plots  --FeaturePlot-dataset-tags limitedBoostedTau,met --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_res_auto \
  --FeaturePlot-blinded --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png  --FeaturePlot-log-y True  --workers 8



  ########################################################################################################   ########################################################################################################   ######################################################################################################## 
  ######################################################################################################## DNN RETRAINING   ######################################################################################################## 
  ########################################################################################################   ########################################################################################################   ######################################################################################################## 


law run MergeCategorizationWrapper --version prod_251029_DNNtraining --PreprocessRDF-version prod_251029  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_boosted_bb_boostedTau_loose  \
 --Categorization-feature-modules-file modulesrdf_DNN --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference False --systematic-names central \
 --dataset-tags met,limitedBoostedTau,resSignal  \
  --workers 6
law run MergeCategorizationWrapper --version prod_251029_DNNtraining --PreprocessRDF-version prod_251029  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_boosted_bb_boostedTau_loose  \
 --Categorization-feature-modules-file modulesrdf_DNN --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference False --systematic-names central \
 --dataset-names st_tw_antitop,st_tw_top,ttw_lnu,tt_ht600,tt_ht800,tt_ht1200  \
  --workers 4


# ZH
law run MergeCategorizationWrapper --version prod_251029_DNNtraining --PreprocessRDF-version prod_251029  --config-name bul_${YEAR}_ZbbHtt_v12 --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_boosted_bb_boostedTau_loose  \
 --Categorization-feature-modules-file modulesrdf_DNN --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference False --systematic-names central \
 --dataset-tags met,limitedBoostedTau,resSignal  --dataset-names st_tw_antitop,st_tw_top,ttw_lnu,tt_ht600,tt_ht800,tt_ht1200 --workers 10 \
  --Categorization-workflow htcondor --Categorization-htcondor-scheduler llrt3condor.in2p3.fr   --Categorization-retries 0 \
 --Categorization-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=short,WNTag=el9,request_memory=2.5G,request_disk=1G'\
  --Categorization-poll-interval 2 --Categorization-parallel-jobs 5 --Categorization-tasks-per-job 2 \
  --workers 30
law run MergeCategorizationWrapper --version prod_251029_DNNtraining --PreprocessRDF-version prod_251029  --config-name bul_${YEAR}_ZttHbb_v12 --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_boosted_bb_boostedTau_loose  \
 --Categorization-feature-modules-file modulesrdf_DNN --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference False --systematic-names central \
 --dataset-tags met,limitedBoostedTau,resSignal  --dataset-names st_tw_antitop,st_tw_top,ttw_lnu,tt_ht600,tt_ht800,tt_ht1200 --workers 10 \
  --Categorization-workflow htcondor --Categorization-htcondor-scheduler llrt3condor.in2p3.fr   --Categorization-retries 0 \
 --Categorization-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=short,WNTag=el9,request_memory=2.5G,request_disk=1G'\
  --Categorization-poll-interval 2 --Categorization-parallel-jobs 5 --Categorization-tasks-per-job 5 \
  --workers 30





  ########################################################################################################   ########################################################################################################   ######################################################################################################## 
  ######################################################################################################## USING RETRAINED DNN   ######################################################################################################## 
  ########################################################################################################   ########################################################################################################   ######################################################################################################## 



law run CategorizationDNNBatchWrapper --version prod_251029_DNNretrained_v1  --dataset-tags met,limitedBoostedTau,resSignal --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_251029 --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_boosted_bb_boostedTau --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G'\
  --CategorizationDNNBatchRunner-poll-interval 2 --CategorizationDNNBatchRunner-parallel-jobs 30  --CategorizationDNNBatchRunner-branch-chunking 1 --workers 20 --CategorizationDNNBatchRunner-ignore-submission
law run CategorizationDNNBatchWrapper --version prod_251029_DNNretrained_v1  --dataset-tags met,limitedBoostedTau,resSignal --config-name bul_${YEAR}_ZbbHtt_v12 \
 --PreprocessRDF-version prod_251029 --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZbbHtt_OC90_boosted_bb_boostedTau --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=short,WNTag=el9,request_memory=3.5G,request_disk=2G'\
  --CategorizationDNNBatchRunner-poll-interval 2 --CategorizationDNNBatchRunner-parallel-jobs 30  --CategorizationDNNBatchRunner-branch-chunking 3 --workers 20 --CategorizationDNNBatchRunner-ignore-submission
law run CategorizationDNNBatchWrapper --version prod_251029_DNNretrained_v1  --dataset-tags met,limitedBoostedTau,resSignal --config-name bul_${YEAR}_ZttHbb_v12 \
 --PreprocessRDF-version prod_251029 --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZttHbb_OC90_boosted_bb_boostedTau --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=short,WNTag=el9,request_memory=3.5G,request_disk=2G'\
  --CategorizationDNNBatchRunner-poll-interval 2 --CategorizationDNNBatchRunner-parallel-jobs 30  --CategorizationDNNBatchRunner-branch-chunking 1 --workers 20 --CategorizationDNNBatchRunner-ignore-submission



law run MergeCategorizationWrapper --version prod_251029_DNNretrained_v1 --PreprocessRDF-version prod_251029  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_EC90_boosted_bb_boostedTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --dataset-tags met,limitedBoostedTau,resSignal  \
  --workers 5





law run PrePlot --version prod_251029_DNNretrained_v1  --MergeCategorization-version prod_251029_DNNretrained_v1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-name tt_sl \
  --category-name ZZ_EC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 15 
law run PrePlot --version prod_251029_DNNretrained_v1_test  --MergeCategorization-version prod_251029_DNNretrained_v1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
 --dataset-name tt_sl \
  --category-name ZbbHtt_OC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_retrained_300bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics False --workers 15 

law run MergePrePlotWrapper --version prod_251029_DNNretrained_v1  --MergeCategorization-version prod_251029_DNNretrained_v1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags met,limitedBoostedTau,resSignal  \
  --category-names ZZ_EC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 1 \
  --workers 40 --PrePlot-parallel-jobs 5


dnn_res_retrained_
law run MergePrePlotWrapper --version prod_251029_DNNretrained_v1_noSysts_v3  --MergeCategorization-version prod_251029_DNNretrained_v1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
 --dataset-tags met,limitedBoostedTau,resSignal  \
  --category-names ZbbHtt_OC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_retrained_300bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics False --workers 10 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0,request_memory=2G' --PrePlotWrapper-auto-request-memory False --PrePlot-tasks-per-job 10 \
  --workers 30 --PrePlot-parallel-jobs 5
law run MergePrePlotWrapper --version prod_251029_DNNretrained_v1_noSysts_v3  --MergeCategorization-version prod_251029_DNNretrained_v1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZttHbb_v12 \
 --dataset-tags met,limitedBoostedTau,resSignal  \
  --category-names ZttHbb_OC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_retrained_300bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics False --workers 7 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 4 \
  --workers 50 --PrePlot-parallel-jobs 5



######### resonant
# Making resonant datacards : 
# 1) usual PrePlot with everything (can be shared with regular plotting)
# 2) FeatureHistogram with datacard_zz_res_reduced, incl. all resonant samples & all DNN masses (as for some reason '--FeatureHistogram-dataset-names-after-skip NO_STR' does not work as it should)
# 3) FeatureHistogramRebin, separately for each mass. 
# 4) CreateDatacards, separately for each mass

# for rebinning computation
law run FeatureHistogramWrapper --version prod_251029_DNNretrained_v1_noRebin --MergePrePlot-version prod_251029_DNNretrained_v1 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-dataset-tags limitedBoostedTau,met,resSignal --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_retrained_100b  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd False --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin False --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 5
law run FeatureHistogramWrapper --version prod_251029_DNNretrained_v1_noSysts_v3_noRebin --MergePrePlot-version prod_251029_DNNretrained_v1_noSysts_v3 --PrePlot-no-run  --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_OC90_boosted_bb_boostedTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeatureHistogram-store-systematics False \
 --FeatureHistogram-dataset-tags limitedBoostedTau,met,resSignal --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_retrained_300bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd False --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin False --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 5
law run FeatureHistogramWrapper --version prod_251029_DNNretrained_v1_noSysts_v3_noRebin --MergePrePlot-version prod_251029_DNNretrained_v1_noSysts_v3 --PrePlot-no-run  --config-name bul_${YEAR}_ZttHbb_v12 \
 --category-names ZttHbb_OC90_boosted_bb_boostedTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeatureHistogram-store-systematics False  \
 --FeatureHistogram-dataset-tags limitedBoostedTau,met,resSignal --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_retrained_300bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd False --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin False --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 5


law run FeatureHistogramWrapper --version prod_251029_DNNretrained_v2 --MergePrePlot-version prod_251029_DNNretrained_v1 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-dataset-tags limitedBoostedTau,met,resSignal --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_retrained_100b  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd True --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 20


# ZZ --CreateDatacards-float-bkg-norm-boosted 2016 
law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio  --version prod_251029_DNNretrained_v2_noRebin_cards_v1 --version-template prod_251029_DNNretrained_v2_noRebin_cards_v1/M__MASS__ --FeatureHistogram-version prod_251029_DNNretrained_v2 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000  \
  --feature-names-template dnn_ZZ_retrainedBoosted_100b_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_retrained_100b \
  --CreateDatacards-dataset-tags limitedBoostedTau,met,resSignal --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-dataset-tags limitedBoostedTau,met,resSignal --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZZ_EC90_boosted_bb_boostedTau  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --FeatureHistogram-pre-rebin  --CreateDatacards-merge-bins False --FeaturePlot-merge-bins False --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True  --FeatureHistogram-hide-data False --FeaturePlot-hide-data False \
 --CreateDatacards-do-qcd --FeatureHistogram-do-qcd --FeaturePlot-do-qcd  --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False --CreateDatacards-qcd-uncertainty-poisson --FeatureHistogram-qcd-uncertainty-poisson --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot   --workers 5 \
 --make-plots  --FeaturePlot-dataset-tags limitedBoostedTau,met --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_res_auto \
  --FeaturePlot-blinded --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png  --FeaturePlot-log-y True  --workers 8
