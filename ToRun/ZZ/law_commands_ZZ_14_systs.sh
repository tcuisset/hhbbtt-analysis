# TODO next prod
# fix MET/METNoMu cut

# neglected systs jec_3,jec_5,jec_8,jec_10,ele_scale,ele_resolution
law run PreprocessRDFWrapper --version prod_251029_systs --category-name base_selection_fully_boosted --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags limitedBoostedTau,resSignal --dataset-names st_tw_antitop,st_tw_top,ttw_lnu,zz_sl_signal,zz_sl_background,wminush_hbb_wqq --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central,jec_1,jec_2,jec_4,jec_6,jec_7,jec_9,jec_11,jer,tes,met_unclustered \
  --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 15  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-30,T3queue=short,WNTag=el9,request_memory=5G' \
  --PreprocessRDF-retries 0 --PreprocessRDF-ignore-submission --workers 15 --PreprocessRDF-parallel-jobs 30 --workers 40 --PreprocessRDF-tasks-per-job 2


law run PreprocessRDFWrapper --version prod_251029_systs --category-name base_selection_fully_boosted --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags met  --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central \
  --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 15  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-30,T3queue=long,WNTag=el9,request_memory=5G' \
  --PreprocessRDF-retries 0 --workers 15 --PreprocessRDF-parallel-jobs 30 --workers 40 --PreprocessRDF-tasks-per-job 1


law run PreprocessRDFWrapper --version prod_251029_systs --category-name base_selection_fully_boosted --config-name bul_${YEAR}_ZbbHtt_v12 \
 --dataset-tags resSignal,zh --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central,jec_1,jec_2,jec_4,jec_6,jec_7,jec_9,jec_11,jer,tes,met_unclustered \
  --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 5  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-30,T3queue=long,WNTag=el9,request_memory=4G' \
  --PreprocessRDF-retries 0 --PreprocessRDF-parallel-jobs 50 --workers 15 --PreprocessRDF-tasks-per-job 1





################################ CATEGORIZATION
law run CategorizationDNNBatchWrapper --version prod_251029_systs_DNNretrained_v1 --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_251029_systs --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_boosted_bb_boostedTau --systematic-names central,jec_1,jec_2,jec_4,jec_6,jec_7,jec_9,jec_11,jer,tes,met_unclustered \
    --dataset-tags met,limitedBoostedTau,resSignal  --dataset-names st_tw_antitop,st_tw_top,ttw_lnu,zz_sl_signal,zz_sl_background,wminush_hbb_wqq --workers 10 \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G'\
  --CategorizationDNNBatchRunner-poll-interval 3 --CategorizationDNNBatchRunner-parallel-jobs 30  --workers 30 --CategorizationDNNBatchRunner-ignore-submission

law run CategorizationDNNBatchWrapper --version prod_251029_systs_DNNretrained_v1 --config-name bul_${YEAR}_ZbbHtt_v12 \
 --PreprocessRDF-version prod_251029_systs --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZbbHtt_OC90_boosted_bb_boostedTau --systematic-names central,jec_1,jec_2,jec_4,jec_6,jec_7,jec_9,jec_11,jer,tes,met_unclustered \
    --dataset-tags met,limitedBoostedTau,resSignal,zh  --dataset-names st_tw_antitop,st_tw_top,ttw_lnu --workers 10 \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G'\
  --CategorizationDNNBatchRunner-poll-interval 3 --CategorizationDNNBatchRunner-parallel-jobs 30  --workers 30 --CategorizationDNNBatchRunner-ignore-submission
law run CategorizationDNNBatchWrapper --version prod_251029_systs_DNNretrained_v1 --config-name bul_${YEAR}_ZttHbb_v12 \
 --PreprocessRDF-version prod_251029_systs --PreprocessRDF-category-name base_selection_fully_boosted --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZttHbb_OC90_boosted_bb_boostedTau --systematic-names central,jec_1,jec_2,jec_4,jec_6,jec_7,jec_9,jec_11,jer,tes,met_unclustered \
    --dataset-tags met,limitedBoostedTau,resSignal,zh  --dataset-names st_tw_antitop,st_tw_top,ttw_lnu --workers 10 \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G'\
  --CategorizationDNNBatchRunner-poll-interval 3 --CategorizationDNNBatchRunner-parallel-jobs 30  --workers 30 --CategorizationDNNBatchRunner-ignore-submission




#################################### PREPLOT
law run PrePlot --version prod_251029_systs_DNNretrained_v4  --MergeCategorization-version prod_251029_systs_DNNretrained_v1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-name wminush_hbb_wqq \
  --category-name ZZ_EC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_retrained_300bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 15 


# PrePlot prod_251029_systs_DNNretrained_v1 missed JEC systs. Redoing v2 with fix (MergeCat is same)
# prod_251029_systs_DNNretrained_v3 is bugged
# prod_251029_systs_DNNretrained_v4 has fixed PNet SF
law run MergePrePlotWrapper --version prod_251029_systs_DNNretrained_v3  --MergeCategorization-version prod_251029_systs_DNNretrained_v1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags met,limitedBoostedTau,resSignal  --dataset-names st_tw_antitop,st_tw_top,ttw_lnu,wminush_hbb_wqq \
  --category-names ZZ_EC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_retrained_100b --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 40 --PrePlot-parallel-jobs 5

law run MergePrePlotWrapper --version prod_251029_systs_DNNretrained_v4  --MergeCategorization-version prod_251029_systs_DNNretrained_v1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
 --dataset-tags met,limitedBoostedTau,resSignal  --dataset-names st_tw_antitop,st_tw_top,ttw_lnu \
  --category-names ZbbHtt_OC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_retrained_300bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 40 --PrePlot-parallel-jobs 5
law run MergePrePlotWrapper --version prod_251029_systs_DNNretrained_v4  --MergeCategorization-version prod_251029_systs_DNNretrained_v1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZttHbb_v12 \
 --dataset-tags met,limitedBoostedTau,resSignal  --dataset-names st_tw_antitop,st_tw_top,ttw_lnu \
  --category-names ZttHbb_OC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_retrained_300bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 40 --PrePlot-parallel-jobs 5



law run FeatureHistogramWrapper --version prod_251029_systs_DNNretrained_v4 --MergePrePlot-version prod_251029_systs_DNNretrained_v4 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-dataset-tags limitedBoostedTau,met,resSignal --FeatureHistogram-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_retrained_100b  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd True --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 10

law run FeatureHistogramWrapper --version prod_251029_systs_DNNretrained_v4 --MergePrePlot-version prod_251029_systs_DNNretrained_v4 --PrePlot-no-run  --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_OC90_boosted_bb_boostedTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-dataset-tags limitedBoostedTau,met,resSignal --FeatureHistogram-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_retrained_300bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd True --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 10
law run FeatureHistogramWrapper --version prod_251029_systs_DNNretrained_v4 --MergePrePlot-version prod_251029_systs_DNNretrained_v4 --PrePlot-no-run  --config-name bul_${YEAR}_ZttHbb_v12 \
 --category-names ZttHbb_OC90_boosted_bb_boostedTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-dataset-tags limitedBoostedTau,met,resSignal --FeatureHistogram-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_retrained_300bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd True --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 10



# prod_251029_systs_DNNretrained_v2_cards_v5 has framework-computed top pt reweighting (instead of fitted function hardcoded)
# prod_251029_systs_DNNretrained_v2_cards_v6 decorrelated across years the Xbb tag uncert
# prod_251029_systs_DNNretrained_v2_cards_v7 bugged
# prod_251029_systs_DNNretrained_v2_cards_v10 has fixed systematics (QCDscale ttbar, Xbbtag uncerts)
law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio  --version prod_251029_systs_DNNretrained_v2_cards_v10 --version-template prod_251029_systs_DNNretrained_v2_cards_v10/M__MASS__ --FeatureHistogram-version prod_251029_systs_DNNretrained_v2 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000  \
  --feature-names-template dnn_ZZ_retrainedBoosted_100b_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_retrained_100b \
  --CreateDatacards-dataset-tags limitedBoostedTau,met,resSignal --CreateDatacards-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-dataset-tags limitedBoostedTau,met,resSignal  --FeatureHistogram-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZZ_EC90_boosted_bb_boostedTau  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --FeatureHistogram-pre-rebin  --CreateDatacards-merge-bins False --FeaturePlot-merge-bins False --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True  --FeatureHistogram-hide-data False --FeaturePlot-hide-data False \
 --CreateDatacards-do-qcd --FeatureHistogram-do-qcd --FeaturePlot-do-qcd  --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False --CreateDatacards-qcd-uncertainty-poisson --FeatureHistogram-qcd-uncertainty-poisson --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot   --workers 5 \
 --make-plots  --FeaturePlot-dataset-tags limitedBoostedTau,met --FeaturePlot-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_res_auto \
  --FeaturePlot-blinded --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png  --FeaturePlot-log-y True  --workers 8

law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio  --version prod_251029_systs_DNNretrained_v4_cards_v11 --version-template prod_251029_systs_DNNretrained_v4_cards_v11/M__MASS__ --FeatureHistogram-version prod_251029_systs_DNNretrained_v4 --config-name bul_${YEAR}_ZbbHtt_v12  \
 --resonant-masses 500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000 \
  --feature-names-template dnn_ZH_retrainedBoosted_300bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_retrained_300bv \
  --CreateDatacards-dataset-tags limitedBoostedTau,met,resSignal --CreateDatacards-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets  --dataset-names-after-skip-template ZprimeToZH_ZToBB_HToTauTau_M__MASS__,ZprimeToZH_ZToTauTau_HToBB_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-dataset-tags limitedBoostedTau,met,resSignal  --FeatureHistogram-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZbbHtt_OC90_boosted_bb_boostedTau  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --FeatureHistogram-pre-rebin  --CreateDatacards-merge-bins False --FeaturePlot-merge-bins False --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True  --FeatureHistogram-hide-data False --FeaturePlot-hide-data False \
 --CreateDatacards-do-qcd --FeatureHistogram-do-qcd --FeaturePlot-do-qcd  --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False --CreateDatacards-qcd-uncertainty-poisson --FeatureHistogram-qcd-uncertainty-poisson --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot   --workers 5 \
 --make-plots  --FeaturePlot-dataset-tags limitedBoostedTau,met --FeaturePlot-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_res_auto \
  --FeaturePlot-blinded --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png  --FeaturePlot-log-y True  --workers 8
law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio  --version prod_251029_systs_DNNretrained_v4_cards_v11 --version-template prod_251029_systs_DNNretrained_v4_cards_v11/M__MASS__ --FeatureHistogram-version prod_251029_systs_DNNretrained_v4 --config-name bul_${YEAR}_ZttHbb_v12  \
 --resonant-masses 500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000 \
  --feature-names-template dnn_ZH_retrainedBoosted_300bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_retrained_300bv \
  --CreateDatacards-dataset-tags limitedBoostedTau,met,resSignal --CreateDatacards-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets  --dataset-names-after-skip-template ZprimeToZH_ZToTauTau_HToBB_M__MASS__,ZprimeToZH_ZToBB_HToTauTau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-dataset-tags limitedBoostedTau,met,resSignal  --FeatureHistogram-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZttHbb_OC90_boosted_bb_boostedTau  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --FeatureHistogram-pre-rebin  --CreateDatacards-merge-bins False --FeaturePlot-merge-bins False --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True  --FeatureHistogram-hide-data False --FeaturePlot-hide-data False \
 --CreateDatacards-do-qcd --FeatureHistogram-do-qcd --FeaturePlot-do-qcd  --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False --CreateDatacards-qcd-uncertainty-poisson --FeatureHistogram-qcd-uncertainty-poisson --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot   --workers 5 \
 --make-plots  --FeaturePlot-dataset-tags limitedBoostedTau,met --FeaturePlot-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_res_auto \
  --FeaturePlot-blinded --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png  --FeaturePlot-log-y True  --workers 8




  ########################################################################################################   ########################################################################################################   ######################################################################################################## 
  ######################################################################################################## RERUNNING BOOSTED_HPS   ######################################################################################################## 
  ########################################################################################################   ########################################################################################################   ######################################################################################################## 
# prod_250516_v7 : add new treatment of PNet SF
law run PrePlot --version prod_250516_v7_test1  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-name tt_sl \
  --category-name ZZ_EC90_boosted_bb_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_500bv,dnn_nonres_500bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 15 


law run MergePrePlotWrapper --version prod_250516_v7  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault,met  \
  --category-name ZZ_EC90_boosted_bb_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_500bv,dnn_nonres_500bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=1' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 50 --PrePlot-parallel-jobs 10
law run MergePrePlotWrapper --version prod_250516_v7  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
 --skip-dataset-tags nonDefault,met  \
  --category-name ZbbHtt_OC90_boosted_bb_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_500bv,dnn_nonres_500bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=1' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 40 --PrePlot-parallel-jobs 10
law run MergePrePlotWrapper --version prod_250516_v7  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZttHbb_v12 \
 --skip-dataset-tags nonDefault,met  \
  --category-name ZttHbb_OC90_boosted_bb_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_500bv,dnn_nonres_500bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=1' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 40 --PrePlot-parallel-jobs 10

law run FeatureHistogramWrapper --version prod_250516_v7 --MergePrePlot-version prod_250516_v7 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
  --FeatureHistogram-skip-dataset-tags nonResOnly,met,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd True --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 8

law run FeatureHistogramWrapper --version prod_250516_v7 --MergePrePlot-version prod_250516_v7 --PrePlot-no-run  --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_OC90_boosted_bb_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
  --FeatureHistogram-skip-dataset-tags nonResOnly,met,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd True --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 8
law run FeatureHistogramWrapper --version prod_250516_v7 --MergePrePlot-version prod_250516_v7 --PrePlot-no-run  --config-name bul_${YEAR}_ZttHbb_v12 \
 --category-names ZttHbb_OC90_boosted_bb_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
  --FeatureHistogram-skip-dataset-tags nonResOnly,met,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd True --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 8


law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio  --version prod_250516_v7_cards_v10 --version-template prod_250516_v7_cards_v10/M__MASS__ --FeatureHistogram-version prod_250516_v7 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000  \
  --feature-names-template dnn_ZZbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,met,nonDefault,badWjets,resSignal --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,met,nonDefault,badWjets \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZZ_EC90_boosted_bb_HPSTau  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --FeatureHistogram-pre-rebin  --CreateDatacards-merge-bins False --FeaturePlot-merge-bins False --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True  --FeatureHistogram-hide-data False --FeaturePlot-hide-data False \
 --CreateDatacards-do-qcd --FeatureHistogram-do-qcd --FeaturePlot-do-qcd  --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False --CreateDatacards-qcd-uncertainty-poisson --FeatureHistogram-qcd-uncertainty-poisson --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot   --workers 5 \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets,met  --FeaturePlot-process-group-name datacard_res_auto \
  --FeaturePlot-blinded --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png  --FeaturePlot-log-y True  --workers 8

law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio  --version prod_250516_v7_cards_v11 --version-template prod_250516_v7_cards_v11/M__MASS__ --FeatureHistogram-version prod_250516_v7 --config-name bul_${YEAR}_ZbbHtt_v12  \
 --resonant-masses 500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000 \
  --feature-names-template dnn_ZHbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,met,nonDefault,badWjets,resSignal --dataset-names-after-skip-template ZprimeToZH_ZToBB_HToTauTau_M__MASS__,ZprimeToZH_ZToTauTau_HToBB_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,met,nonDefault,badWjets \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZbbHtt_OC90_boosted_bb_HPSTau  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --FeatureHistogram-pre-rebin  --CreateDatacards-merge-bins False --FeaturePlot-merge-bins False --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True  --FeatureHistogram-hide-data False --FeaturePlot-hide-data False \
 --CreateDatacards-do-qcd --FeatureHistogram-do-qcd --FeaturePlot-do-qcd  --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False --CreateDatacards-qcd-uncertainty-poisson --FeatureHistogram-qcd-uncertainty-poisson --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot   --workers 5 \
 --make-plots  --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets,met  --FeaturePlot-process-group-name datacard_res_auto \
  --FeaturePlot-blinded --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png  --FeaturePlot-log-y True  --workers 8
law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio  --version prod_250516_v7_cards_v11 --version-template prod_250516_v7_cards_v11/M__MASS__ --FeatureHistogram-version prod_250516_v7 --config-name bul_${YEAR}_ZttHbb_v12  \
 --resonant-masses 500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000 \
  --feature-names-template dnn_ZHbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,met,nonDefault,badWjets,resSignal --dataset-names-after-skip-template ZprimeToZH_ZToTauTau_HToBB_M__MASS__,ZprimeToZH_ZToBB_HToTauTau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,met,nonDefault,badWjets \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZttHbb_OC90_boosted_bb_HPSTau  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --FeatureHistogram-pre-rebin  --CreateDatacards-merge-bins False --FeaturePlot-merge-bins False --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True  --FeatureHistogram-hide-data False --FeaturePlot-hide-data False \
 --CreateDatacards-do-qcd --FeatureHistogram-do-qcd --FeaturePlot-do-qcd  --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False --CreateDatacards-qcd-uncertainty-poisson --FeatureHistogram-qcd-uncertainty-poisson --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot   --workers 5 \
 --make-plots  --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets,met  --FeaturePlot-process-group-name datacard_res_auto \
  --FeaturePlot-blinded --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png  --FeaturePlot-log-y True  --workers 8



  ########################################################################################################   ########################################################################################################   ######################################################################################################## 
  ######################################################################################################## NON RESONANT  ######################################################################################################## 
  ########################################################################################################   ########################################################################################################   ######################################################################################################## 
# add new treatment of PNet SF
# DNN did not change

####### BOOSTED HPS
law run CreateDatacardsWrapper --CreateDatacards-replace-shape-lnN True   --CreateDatacards-smooth-templates ratio  --version prod_250516_nonres_v7_cards_v11 --FeaturePlot-version prod_250516_nonres_v7_cards_v11 --FeatureHistogram-version prod_250516_v7 --MergePrePlot-version prod_250516_v7  --config-name bul_${YEAR}_ZZ_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets,met --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets,met --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_auto  --category-names ZZ_EC90_boosted_bb_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --CreateDatacards-merge-bins False --CreateDatacards-prune-shape-systs  --CreateDatacards-hide-data False --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogram-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogram-from-merge-preplot --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson  --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZZbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets,met --FeaturePlot-process-group-name datacard_auto \
 --FeaturePlot-merge-bins False  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10

law run CreateDatacardsWrapper --CreateDatacards-replace-shape-lnN True   --CreateDatacards-smooth-templates ratio  --version prod_250516_nonres_v7_cards_v11 --FeaturePlot-version prod_250516_nonres_v7_cards_v11 --FeatureHistogram-version prod_250516_v7 --MergePrePlot-version prod_250516_v7  --config-name bul_${YEAR}_ZbbHtt_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets,met --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets,met --CreateDatacards-feature-names dnn_ZHbbtt_500bv \
 --CreateDatacards-process-group-name datacard_auto  --category-names ZbbHtt_OC90_boosted_bb_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --CreateDatacards-merge-bins False --CreateDatacards-prune-shape-systs  --CreateDatacards-hide-data False --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogram-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogram-from-merge-preplot --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson  --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZHbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets,met --FeaturePlot-process-group-name datacard_auto \
 --FeaturePlot-merge-bins False  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10
law run CreateDatacardsWrapper --CreateDatacards-replace-shape-lnN True   --CreateDatacards-smooth-templates ratio  --version prod_250516_nonres_v7_cards_v11 --FeaturePlot-version prod_250516_nonres_v7_cards_v11 --FeatureHistogram-version prod_250516_v7 --MergePrePlot-version prod_250516_v7  --config-name bul_${YEAR}_ZttHbb_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets,met --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets,met --CreateDatacards-feature-names dnn_ZHbbtt_500bv \
 --CreateDatacards-process-group-name datacard_auto  --category-names ZttHbb_OC90_boosted_bb_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --CreateDatacards-merge-bins False --CreateDatacards-prune-shape-systs  --CreateDatacards-hide-data False --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogram-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogram-from-merge-preplot --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson  --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZHbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets,met --FeaturePlot-process-group-name datacard_auto \
 --FeaturePlot-merge-bins False  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10





####### BOOSTED TAU
prod_250516_fixEC
prod_250516_kinfit_fixResolutionData
law run MergePrePlotWrapper --version prod_251029_nonres  --MergeCategorization-version prod_251029_systs_DNNretrained_v1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags met,limitedBoostedTau  --dataset-names zz_sl_signal,zz_sl_background,st_tw_antitop,st_tw_top,ttw_lnu \
  --category-names ZZ_EC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-names dnn_ZZbbtt_500bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 10 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 40 --PrePlot-parallel-jobs 5

law run MergePrePlotWrapper --version prod_251029_nonres  --MergeCategorization-version prod_251029_systs_DNNretrained_v1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
 --dataset-tags met,limitedBoostedTau,zh --skip-dataset-tags resSignal  --dataset-names st_tw_antitop,st_tw_top,ttw_lnu \
  --category-names ZbbHtt_OC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-names dnn_ZHbbtt_500bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 40 --PrePlot-parallel-jobs 5
law run MergePrePlotWrapper --version prod_251029_nonres  --MergeCategorization-version prod_251029_systs_DNNretrained_v1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZttHbb_v12 \
 --dataset-tags met,limitedBoostedTau,zh --skip-dataset-tags resSignal  --dataset-names st_tw_antitop,st_tw_top,ttw_lnu \
  --category-names ZttHbb_OC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-names dnn_ZHbbtt_500bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 40 --PrePlot-parallel-jobs 5


law run CreateDatacardsWrapper --CreateDatacards-replace-shape-lnN True   --CreateDatacards-smooth-templates ratio  --version prod_251029_nonres_cards_v11 --FeaturePlot-version prod_251029_nonres_cards_v11 --FeatureHistogram-version prod_251029_nonres_cards_v11 --MergePrePlot-version prod_251029_nonres  --config-name bul_${YEAR}_ZZ_v12  \
 --CreateDatacards-dataset-tags limitedBoostedTau,met --CreateDatacards-dataset-names zz_sl_signal,zz_sl_background,st_tw_antitop,st_tw_top,ttw_lnu --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeatureHistogram-dataset-tags limitedBoostedTau,met  --FeatureHistogram-dataset-names zz_sl_signal,zz_sl_background,st_tw_antitop,st_tw_top,ttw_lnu --FeatureHistogram-skip-dataset-tags resOnly,nonDefault,resSignal,badWjets \
 --CreateDatacards-feature-names dnn_ZZbbtt_500bv --CreateDatacards-process-group-name datacard_auto  --category-names ZZ_EC90_boosted_bb_boostedTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --CreateDatacards-merge-bins False --CreateDatacards-prune-shape-systs  --CreateDatacards-hide-data False --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogram-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogram-from-merge-preplot --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson  --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZZbbtt_500bv --FeaturePlot-dataset-tags limitedBoostedTau,met --FeaturePlot-dataset-names zz_sl_signal,zz_sl_background,st_tw_antitop,st_tw_top,ttw_lnu --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets    --FeaturePlot-process-group-name datacard_auto \
 --FeaturePlot-merge-bins False  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10


law run CreateDatacardsWrapper --CreateDatacards-replace-shape-lnN True   --CreateDatacards-smooth-templates ratio  --version prod_251029_nonres_cards_v11 --FeaturePlot-version prod_251029_nonres_cards_v11 --FeatureHistogram-version prod_251029_nonres_cards_v11 --MergePrePlot-version prod_251029_nonres  --config-name bul_${YEAR}_ZbbHtt_v12  \
 --CreateDatacards-dataset-tags limitedBoostedTau,met,zh --CreateDatacards-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeatureHistogram-dataset-tags limitedBoostedTau,met,zh  --FeatureHistogram-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --FeatureHistogram-skip-dataset-tags resOnly,nonDefault,resSignal,badWjets \
 --CreateDatacards-feature-names dnn_ZHbbtt_500bv --CreateDatacards-process-group-name datacard_auto  --category-names ZbbHtt_OC90_boosted_bb_boostedTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --CreateDatacards-merge-bins False --CreateDatacards-prune-shape-systs  --CreateDatacards-hide-data False --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogram-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogram-from-merge-preplot --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson  --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZHbbtt_500bv --FeaturePlot-dataset-tags limitedBoostedTau,met,zh --FeaturePlot-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets    --FeaturePlot-process-group-name datacard_auto \
 --FeaturePlot-merge-bins False  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10
law run CreateDatacardsWrapper --CreateDatacards-replace-shape-lnN True   --CreateDatacards-smooth-templates ratio  --version prod_251029_nonres_cards_v11 --FeaturePlot-version prod_251029_nonres_cards_v11 --FeatureHistogram-version prod_251029_nonres_cards_v11 --MergePrePlot-version prod_251029_nonres  --config-name bul_${YEAR}_ZttHbb_v12  \
 --CreateDatacards-dataset-tags limitedBoostedTau,met,zh --CreateDatacards-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeatureHistogram-dataset-tags limitedBoostedTau,met,zh  --FeatureHistogram-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --FeatureHistogram-skip-dataset-tags resOnly,nonDefault,resSignal,badWjets \
 --CreateDatacards-feature-names dnn_ZHbbtt_500bv --CreateDatacards-process-group-name datacard_auto  --category-names ZttHbb_OC90_boosted_bb_boostedTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --CreateDatacards-merge-bins False --CreateDatacards-prune-shape-systs  --CreateDatacards-hide-data False --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogram-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogram-from-merge-preplot --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson  --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZHbbtt_500bv --FeaturePlot-dataset-tags limitedBoostedTau,met,zh --FeaturePlot-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets    --FeaturePlot-process-group-name datacard_auto \
 --FeaturePlot-merge-bins False  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10



--CreateDatacards-dataset-tags limitedBoostedTau,met,resSignal --CreateDatacards-dataset-names st_tw_antitop,st_tw_top,ttw_lnu --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets



