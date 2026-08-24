# Can you estimate the amount of contamination of other bbtautau final states? (HH(bbtautau), HH(bbWW), WH(taunubb), WH(qqtautau, )

# bbWW
/GluGluToHHTobbVV_node_cHHH1_TuneCP5_13TeV-powheg-pythia8/RunIISummer20UL18NanoAODv9-106X_upgrade2018_realistic_v16_L1v1-v1/NANOAODSIM
/GluGluToHHTobbVV_node_cHHH1_TuneCP5_13TeV-powheg-pythia8/RunIISummer20UL18MiniAODv2-106X_upgrade2018_realistic_v16_L1v1-v1/MINIAODSIM
# 10M evts

WH(qqtautau) : wminush_htt & wplus_htt : already included : /WminusHToTauTau_M125_TuneCP5_13TeV-powheg-pythia8/*

WH(taunubb) : W + H->bb : 
/WplusH_HToBB_WToLNu_M-125_TuneCP5_13TeV-powheg-pythia8/RunIISummer20UL18MiniAODv2-106X_upgrade2018_realistic_v16_L1v1-v1/MINIAODSIM
/WplusH_HToBB_WToQQ_M-125_TuneCP5_13TeV-powheg-pythia8/RunIISummer20UL18MiniAODv2-106X_upgrade2018_realistic_v16_L1v1-v2/MINIAODSIM



law run PreprocessRDFWrapper --version prod_250315_withCatVars --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names ggHH_bbVV,wminush_hbb_wlnu,wminush_hbb_wqq,wminush_htt,ggf_sm,zz_sl_signal --PreprocessRDF-modules-file modulesrdf_preprocAndCat \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_contamination_studies --systematic-names central \
 --workers 5



# checking stuff
law run PreprocessRDFWrapper --version prod_260101_test3 --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names ggH_bb,tth_nonbb --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_contamination_studies --systematic-names central \
  --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 15  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-30,T3queue=short,WNTag=el9,request_memory=5G' \
  --PreprocessRDF-retries 0 --PreprocessRDF-ignore-submission --workers 15 --PreprocessRDF-parallel-jobs 30 --workers 40 --PreprocessRDF-tasks-per-job 2
law run CategorizationDNNBatchWrapper --version prod_260101_test3 --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_260101_test3 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --systematic-names central \
    --dataset-names tth_nonbb --workers 10 \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=short,WNTag=el9,request_memory=3.5G,request_disk=2G'\
  --CategorizationDNNBatchRunner-poll-interval 3 --CategorizationDNNBatchRunner-parallel-jobs 30  --workers 30 --CategorizationDNNBatchRunner-ignore-submission
law run MergeCategorizationWrapper --version prod_260101_test3 --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_260101_test3 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --MergeCategorization-from-DNN-inference True --Categorization-no-run \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --systematic-names central \
    --dataset-names tth_nonbb --workers 10 