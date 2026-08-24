# BoostedTaus 7th prod 
# TODO list for nthis prod
# - fixed DeepTau SFs WPs
# - add Muon vertex cuts for boostedTau (see slide 7 https://indico.cern.ch/event/1501816/contributions/6327020/attachments/2999272/5284907/BoostedTauIDSF_Jan20_2.pdf)
# - mutau : consider deltaR>0.1 instead 0.05 (SFs were derived at 0.1 & significant QCD at low deltaR)
# - save btagWeightReshape & idAndIsoAnfFakeSF as float instead of double to save space
# - fix jet resolution input in data for HHKinFit

cd /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/frameworkJobs && source setup.sh
YEAR=2018

law run PreprocessRDFWrapper --version prod_250516 --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags data,nonDefault --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
  --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 15  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-20,T3queue=long,WNTag=el9,request_memory=6G' \
  --PreprocessRDF-retries 0 --PreprocessRDF-parallel-jobs 150 --workers 40 --PreprocessRDF-tasks-per-job 1

law run PreprocessRDFWrapper --version prod_250516 --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags data --skip-dataset-tags nonDefault --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central \
  --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 15  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=10,T3queue=long,WNTag=el9,request_memory=3G' \
  --PreprocessRDF-retries 0 --PreprocessRDF-parallel-jobs 150 --workers 40 --PreprocessRDF-tasks-per-job 1

# ZH
law run PreprocessRDFWrapper --version prod_250516 --category-name base_selection --config-name bul_${YEAR}_ZbbHtt_v12 \
 --dataset-tags zh --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
  --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 15  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=6G' \
  --PreprocessRDF-retries 0 --workers 20
law run PreprocessRDFWrapper --version prod_250516 --category-name base_selection --config-name bul_${YEAR}_ZttHbb_v12 \
 --dataset-tags zh --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
  --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 15 \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=6G' \
  --PreprocessRDF-retries 0 --workers 20


## bugged
cd /data_CMS/cms/cuisset/cmt/PreprocessRDF/bul_2017_ZbbHtt_v12/zh_zbb_htt_background/cat_base_selection/prod_250516/;
for f in data_*_0.root; do
mv $f $f.bak
done
/data_CMS/cms/cuisset/cmt/PreprocessRDF/bul_2017_ZttHbb_v12/ZprimeToZH_ZToBB_HToTauTau_M6000/cat_base_selection/prod_250516/data_jec_5_down_1.root
/data_CMS/cms/cuisset/cmt/PreprocessRDF/bul_2017_ZbbHtt_v12/zh_zbb_htt_background/cat_base_selection/prod_250516/data_jec_2_up_0.root
########################################
law run CategorizationDNNBatchWrapper --version prod_250516 --skip-dataset-tags nonDefault --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250516 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 10 --CategorizationDNNBatchRunner-parallel-jobs 30 --workers 10

# ZH
law run CategorizationDNNBatchWrapper --version prod_250516 --skip-dataset-tags nonDefault --config-name bul_${YEAR}_ZbbHtt_v12 \
 --PreprocessRDF-version prod_250516 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G,priority=-20' --CategorizationDNNBatchRunner-poll-interval 10 --CategorizationDNNBatchRunner-parallel-jobs 50 --workers 8 --CategorizationDNNBatchRunner-ignore-submission

law run CategorizationDNNBatchWrapper --version prod_250516 --skip-dataset-tags nonDefault --config-name bul_${YEAR}_ZttHbb_v12 \
 --PreprocessRDF-version prod_250516 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G,priority=-20' --CategorizationDNNBatchRunner-poll-interval 10 --CategorizationDNNBatchRunner-parallel-jobs 50 --workers 8





####################################################################### MergeCategorization
law run MergeCategorizationWrapper --version prod_250516 --PreprocessRDF-version prod_250516  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_boosted_bb_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
 --skip-dataset-tags nonDefault \
  --workers 10 --skip-dataset-names tt_sl

law run MergeCategorizationWrapper --version prod_250516 --PreprocessRDF-version prod_250516  --config-name bul_${YEAR}_ZbbHtt_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
 --skip-dataset-tags nonDefault \
  --workers 10
law run MergeCategorizationWrapper --version prod_250516 --PreprocessRDF-version prod_250516  --config-name bul_${YEAR}_ZttHbb_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
 --skip-dataset-tags nonDefault \
  --workers 10





################################################################################################################################################################################################################################################################################################################################################
################################################################################################################ PrePlot
################################################################################################################################################################################################################################

####################################################################### PrePlot v1
law run MergePrePlotWrapper --version prod_250516_dnnNonRes  --MergeCategorization-version prod_250516 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault,resSignal \
  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_nonres --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 3  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=2G' --PrePlotWrapper-auto-request-memory False \
  --workers 30 --PrePlot-tasks-per-job 5

law run FeatureHistogramWrapper --version prod_250516_dnnNonRes_v1 --MergePrePlot-version prod_250516_dnnNonRes --PrePlot-version prod_250516_dnnNonRes --PrePlot-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-feature-tags dnn_nonres --FeatureHistogram-process-group-name datacard_zz \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --MergePrePlot-store-systematics True --FeatureHistogram-store-systematics True  --workers 10

# --CreateDatacards-smooth-templates ratio
law run CreateDatacardsWrapper --version prod_250516_dnnNonRes_v1_noSmooth --FeaturePlot-version prod_250516_dnnNonRes_v1 --FeatureHistogramRebin-version prod_250516_dnnNonRes_v1 --FeatureHistogram-version prod_250516_dnnNonRes_v1 --config-name bul_${YEAR}_ZZ_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_zz  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --CreateDatacards-store-systematics True  \
 --FeatureHistogramRebin-hide-data False --FeatureHistogram-hide-data False --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZZbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10



####################################################################### PrePlot v2 : fixing MET trigger SF (and making res DNN)
## resonant
# prod_250516_dnnRes for 2017-16, prod_250516_dnnRes_v2 for 2018
law run MergePrePlotWrapper --version prod_250516_dnnRes_v2  --MergeCategorization-version prod_250516 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault \
  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_500bv,dnn_nonres_500bv --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=-6' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 25 --PrePlot-parallel-jobs 5

law run MergePrePlotWrapper --version prod_250516_dnnRes  --MergeCategorization-version prod_250516 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
 --skip-dataset-tags nonDefault \
  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_500bv,dnn_nonres_500bv --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=-10' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 5 \
  --workers 10 --PrePlot-parallel-jobs 5
law run MergePrePlotWrapper --version prod_250516_dnnRes  --MergeCategorization-version prod_250516 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZttHbb_v12 \
 --skip-dataset-tags nonDefault \
  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_500bv,dnn_nonres_500bv --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=-10' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 5 \
  --workers 10 --PrePlot-parallel-jobs 5

# ZbbHtt dnn_nonres ---- NON RESONANT
law run MergePrePlotWrapper --version prod_250516_dnnNonRes_fixMET  --MergeCategorization-version prod_250516 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
 --skip-dataset-tags nonDefault,resSignal,resOnly \
  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_nonres_500bv --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9' --PrePlotWrapper-auto-request-memory True \
  --workers 30 
law run MergePrePlotWrapper --version prod_250516_dnnNonRes_fixMET  --MergeCategorization-version prod_250516 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZttHbb_v12 \
 --skip-dataset-tags nonDefault,resSignal,resOnly \
  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_nonres_500bv --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 10  --PrePlot-retries 0 --Pre 
law run CreateDatacardsWrapper --version prod_250516_dnnNonRes_v3_noSmooth --FeaturePlot-version prod_250516_dnnNonRes_v3 --FeatureHistogramRebin-version prod_250516_dnnNonRes_v3 --FeatureHistogram-version prod_250516_dnnNonRes_v3 --MergePrePlot-version prod_250516_dnnRes --config-name bul_${YEAR}_ZbbHtt_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZHbbtt_500bv \
 --CreateDatacards-process-group-name $PG_NAME  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogramRebin-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZHbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name $PG_NAME \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10

PG_NAME=datacard
law run CreateDatacardsWrapper --version prod_250516_dnnNonRes_v3_noSmooth --FeaturePlot-version prod_250516_dnnNonRes_v3 --FeatureHistogramRebin-version prod_250516_dnnNonRes_v3 --FeatureHistogram-version prod_250516_dnnNonRes_v3 --MergePrePlot-version prod_250516_dnnRes --config-name bul_${YEAR}_ZttHbb_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZHbbtt_500bv \
 --CreateDatacards-process-group-name $PG_NAME  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogramRebin-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZHbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name $PG_NAME \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10



####################################################################### new featurehistogram : with fixed QCD estimation  in boosted (same preplot ,different featurehistogram)
law run FeatureHistogramWrapper --version prod_250516_dnnNonRes_v1 --MergePrePlot-version prod_250516_dnnRes_v2 --PrePlot-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-feature-tags dnn_nonres --FeatureHistogram-process-group-name datacard_zz \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --MergePrePlot-store-systematics True --FeatureHistogram-store-systematics True  --workers 10

# preplot versions : prod_250516_dnnRes for 2017-16, prod_250516_dnnRes_v2 for 2018 ZZ

law run CreateDatacardsWrapper --version prod_250516_dnnNonRes_v4_noSmooth --FeaturePlot-version prod_250516_dnnNonRes_v4 --FeatureHistogramRebin-version prod_250516_dnnNonRes_v4 --FeatureHistogram-version prod_250516_dnnNonRes_v4 --MergePrePlot-version prod_250516_dnnRes  --config-name bul_${YEAR}_ZZ_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_zz  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogramRebin-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZZbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10

# datacard datacard_reduced
PG_NAME=datacard
law run CreateDatacardsWrapper --version prod_250516_dnnNonRes_v4_rebinv2_noSmooth --FeaturePlot-version prod_250516_dnnNonRes_v4_rebinv2 --FeatureHistogramRebin-version prod_250516_dnnNonRes_v4_rebinv2 --FeatureHistogram-version prod_250516_dnnNonRes_v4 --MergePrePlot-version prod_250516_dnnRes --config-name bul_${YEAR}_ZbbHtt_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZHbbtt_500bv \
 --CreateDatacards-process-group-name $PG_NAME  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogramRebin-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZHbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name $PG_NAME \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10
PG_NAME=datacard
law run CreateDatacardsWrapper --version prod_250516_dnnNonRes_v4_rebinv2_noSmooth --FeaturePlot-version prod_250516_dnnNonRes_v4_rebinv2 --FeatureHistogramRebin-version prod_250516_dnnNonRes_v4_rebinv2 --FeatureHistogram-version prod_250516_dnnNonRes_v4 --MergePrePlot-version prod_250516_dnnRes --config-name bul_${YEAR}_ZttHbb_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZHbbtt_500bv \
 --CreateDatacards-process-group-name $PG_NAME  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogramRebin-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZHbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name $PG_NAME \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10



######################################################################################################## resonant
# Making resonant datacards : 
# 1) usual PrePlot with everything (can be shared with regular plotting)
# 2) FeatureHistogram with datacard_zz_res_reduced, incl. all resonant samples & all DNN masses (as for some reason '--FeatureHistogram-dataset-names-after-skip NO_STR' does not work as it should)
# 3) FeatureHistogramRebin, separately for each mass. 
# 4) CreateDatacards, separately for each mass

law run FeatureHistogramWrapper --version prod_250516_dnnRes_v3 --MergePrePlot-version prod_250516_dnnRes --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_zz_res_reduced \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --workers 5

law run FeatureHistogramWrapper --version prod_250516_dnnRes_v3 --MergePrePlot-version prod_250516_dnnRes --PrePlot-no-run  --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_reduced \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --workers 5
law run FeatureHistogramWrapper --version prod_250516_dnnRes_v3 --MergePrePlot-version prod_250516_dnnRes --PrePlot-no-run  --config-name bul_${YEAR}_ZttHbb_v12 \
 --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_reduced \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --workers 5


# datacards
law run CreateDatacardsResonantWrapper --version prod_250516_dnnRes_v3_cards_v3 --version-template prod_250516_dnnRes_v3_cards_v3/M__MASS__ --FeatureHistogramRebin-version prod_250516_dnnRes_v3 --FeatureHistogram-version prod_250516_dnnRes_v3 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000 \
  --feature-names-template dnn_ZZbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_zz_res_reduced  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-hide-data False  \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz_res_reduced  --FeatureHistogramRebin-from-merge-preplot \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --workers 5



############## v4 : fix QCD
law run FeatureHistogramWrapper --version prod_250516_dnnRes_v4 --MergePrePlot-version prod_250516_dnnRes --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_zz_res_reduced \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --workers 5

law run FeatureHistogramWrapper --version prod_250516_dnnRes_v4 --MergePrePlot-version prod_250516_dnnRes --PrePlot-no-run  --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_reduced \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --workers 5
law run FeatureHistogramWrapper --version prod_250516_dnnRes_v4 --MergePrePlot-version prod_250516_dnnRes --PrePlot-no-run  --config-name bul_${YEAR}_ZttHbb_v12 \
 --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_reduced \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --workers 5

law run CreateDatacardsResonantWrapper --version prod_250516_dnnRes_v4_cards_v4_smooth  --CreateDatacards-smooth-templates ratio --version-template prod_250516_dnnRes_v4_cards_v4_smooth/M__MASS__ --FeatureHistogramRebin-version prod_250516_dnnRes_v4_rebinv3 --FeatureHistogram-version prod_250516_dnnRes_v4 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000 \
  --feature-names-template dnn_ZZbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_zz_res_reduced  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-hide-data False  \
 --make-plots False --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz_res_reduced  --FeatureHistogramRebin-from-merge-preplot \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --workers 5


# ZbbHtt
law run CreateDatacardsResonantWrapper --version prod_250516_dnnRes_v4_cards_v3 --version-template prod_250516_dnnRes_v4_cards_v3/M__MASS__ --FeatureHistogramRebin-version prod_250516_dnnRes_v4_rebinv3 --FeatureHistogram-version prod_250516_dnnRes_v4 --config-name bul_${YEAR}_ZbbHtt_v12  \
 --resonant-masses 500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000 \
  --feature-names-template dnn_ZHbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template ZprimeToZH_ZToBB_HToTauTau_M__MASS__,ZprimeToZH_ZToTauTau_HToBB_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly \
 --CreateDatacards-process-group-name datacard_res_reduced  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --workers 5 \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_res_reduced \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False --FeatureHistogramRebin-hide-data False --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --workers 5
# ZttHbb
law run CreateDatacardsResonantWrapper --version prod_250516_dnnRes_v4_cards_v3 --version-template prod_250516_dnnRes_v4_cards_v3/M__MASS__ --FeatureHistogramRebin-version prod_250516_dnnRes_v4_rebinv3 --FeatureHistogram-version prod_250516_dnnRes_v4 --config-name bul_${YEAR}_ZttHbb_v12  \
 --resonant-masses 500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000 \
  --feature-names-template dnn_ZHbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template ZprimeToZH_ZToTauTau_HToBB_M__MASS__,ZprimeToZH_ZToBB_HToTauTau_M__MASS__ --merge-bins-signal-template Zprime_Zh_Ztautauhbb_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly \
 --CreateDatacards-process-group-name datacard_res_reduced  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --workers 5 \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_res_reduced \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False --FeatureHistogramRebin-hide-data False --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --workers 5



# testing stuff
law run CreateDatacardsResonantWrapper --version prod_250516_dnnRes_v4_cards_v2e --version-template prod_250516_dnnRes_v4_cards_v2e/M__MASS__ --FeatureHistogramRebin-version prod_250516_dnnRes_v4_rebinv2e --FeatureHistogram-version prod_250516_dnnRes_v4 --config-name bul_${YEAR}_ZbbHtt_v12  \
 --resonant-masses 1400, \
  --feature-names-template dnn_ZHbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template ZprimeToZH_ZToBB_HToTauTau_M__MASS__,ZprimeToZH_ZToTauTau_HToBB_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly \
 --CreateDatacards-process-group-name datacard_res_reduced  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False  \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_res_reduced \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False --FeatureHistogramRebin-hide-data False --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png 

################################################################################################################################################################################################################################################################################################################################################
################################################################################################################ DATACARDS for GOF (BLINDED)
################################################################################################################################################################################################################################
# --FeaturePlot-version prod_250315_nonResDatacards_v6_blind
law run CreateDatacardsWrapper --version prod_250516_dnnNonRes_v1_noSmooth_blind   --FeatureHistogramRebin-version prod_250516_dnnNonRes_v1 --FeatureHistogram-version prod_250516_dnnNonRes_v1 --config-name bul_${YEAR}_ZZ_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_zz  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs --CreateDatacards-smooth-templates none  --CreateDatacards-hide-data False --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False \
 --FeatureHistogramRebin-hide-data False --FeatureHistogram-hide-data False \
 --CreateDatacards-blind-dnn-distribution --workers 10 \
 --make-plots False --FeaturePlot-feature-names dnn_ZZbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y   --workers 10

# datacard datacard_reduced
PG_NAME=datacard_reduced
law run CreateDatacardsWrapper --version prod_250516_dnnNonRes_v4_noSmooth_blind   --FeatureHistogramRebin-version prod_250516_dnnNonRes_v4 --FeatureHistogram-version prod_250516_dnnNonRes_v4 --config-name bul_${YEAR}_ZbbHtt_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZHbbtt_500bv \
 --CreateDatacards-process-group-name $PG_NAME  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs --CreateDatacards-smooth-templates none  --CreateDatacards-hide-data False --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False \
 --FeatureHistogramRebin-hide-data False --FeatureHistogram-hide-data False \
 --CreateDatacards-blind-dnn-distribution --make-plots False --workers 5

# datacard datacard_reduced
PG_NAME=datacard_reduced
law run CreateDatacardsWrapper --version prod_250516_dnnNonRes_v4_noSmooth_blind   --FeatureHistogramRebin-version prod_250516_dnnNonRes_v4 --FeatureHistogram-version prod_250516_dnnNonRes_v4 --config-name bul_${YEAR}_ZttHbb_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZHbbtt_500bv \
 --CreateDatacards-process-group-name $PG_NAME  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs --CreateDatacards-smooth-templates none  --CreateDatacards-hide-data False --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False \
 --FeatureHistogramRebin-hide-data False --FeatureHistogram-hide-data False \
 --CreateDatacards-blind-dnn-distribution --make-plots False --workers 5




#### resonant
law run CreateDatacardsResonantWrapper --version prod_250516_dnnRes_v4_cards_v3_blind2 --version-template prod_250516_dnnRes_v4_cards_v3_blind2/M__MASS__ --FeatureHistogramRebin-version prod_250516_dnnRes_v4_rebinv3 --FeatureHistogram-version prod_250516_dnnRes_v4 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000 \
  --feature-names-template dnn_ZZbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_zz_res_reduced  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-blind-dnn-distribution --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-hide-data False  \
 --make-plots False  --FeatureHistogramRebin-from-merge-preplot   --workers 5


# ZbbHtt
law run CreateDatacardsResonantWrapper --version prod_250516_dnnRes_v4_cards_v3_blind2 --version-template prod_250516_dnnRes_v4_cards_v3_blind2/M__MASS__ --FeatureHistogramRebin-version prod_250516_dnnRes_v4_rebinv3 --FeatureHistogram-version prod_250516_dnnRes_v4 --config-name bul_${YEAR}_ZbbHtt_v12  \
 --resonant-masses 500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000 \
  --feature-names-template dnn_ZHbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template ZprimeToZH_ZToBB_HToTauTau_M__MASS__,ZprimeToZH_ZToTauTau_HToBB_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly \
 --CreateDatacards-process-group-name datacard_res_reduced  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-blind-dnn-distribution --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --workers 5 \
 --make-plots False --FeatureHistogramRebin-hide-data False --FeatureHistogramRebin-from-merge-preplot  --workers 5
# ZttHbb
law run CreateDatacardsResonantWrapper --version prod_250516_dnnRes_v4_cards_v3_blind2 --version-template prod_250516_dnnRes_v4_cards_v3_blind2/M__MASS__ --FeatureHistogramRebin-version prod_250516_dnnRes_v4_rebinv3 --FeatureHistogram-version prod_250516_dnnRes_v4 --config-name bul_${YEAR}_ZttHbb_v12  \
 --resonant-masses 500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000 \
  --feature-names-template dnn_ZHbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template ZprimeToZH_ZToTauTau_HToBB_M__MASS__,ZprimeToZH_ZToBB_HToTauTau_M__MASS__ --merge-bins-signal-template Zprime_Zh_Ztautauhbb_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly \
 --CreateDatacards-process-group-name datacard_res_reduced  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-blind-dnn-distribution --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --workers 5 \
 --make-plots False --FeatureHistogramRebin-hide-data False --FeatureHistogramRebin-from-merge-preplot  --workers 5






################################################################################################################################################################################################################################################################################################################################################
################################################################################################################ NICE PLOTS
################################################################################################################################################################################################################################


law run RunPlots --version prod_250516_nice/DNNnonRes --mode plot --MergePrePlot-version prod_250516_dnnRes --featureHistogram-feature-tags dnn_nonres_500bv --dnn-feature-tags dnn_nonres_500bv \
  --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --FeatureHistogram-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot  --do-ZZ False --do-ZbbHtt True --do-ZttHbb False --workers 10

--years 2016
law run RunPlots --version prod_250516_nice/DNNnonRes  --mode plot --MergePrePlot-version prod_250516_dnnRes --featureHistogram-feature-tags dnn_nonres_500bv --dnn-feature-tags dnn_nonres_500bv \
  --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot  --do-ZZ True --do-ZbbHtt False --do-ZttHbb False --workers 10 --do-qcd-CR
# 2018 only
law run RunPlots --version prod_250516_nice/DNNnonRes  --mode plot --MergePrePlot-version prod_250516_dnnRes_v2 --featureHistogram-feature-tags dnn_nonres_500bv --dnn-feature-tags dnn_nonres_500bv \
  --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot  --do-ZZ True --do-ZbbHtt False --do-ZttHbb False --workers 10 --years 2018 --do-qcd-CR



law run RunPlots --version prod_250516_nice/DNNnonRes --mode plot --MergePrePlot-version prod_250516_dnnRes --featureHistogram-feature-tags dnn_nonres_500bv --dnn-feature-tags dnn_nonres_500bv   --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot --do-ZZ False --do-ZbbHtt True --do-ZttHbb False --workers 10 --do-qcd-CR 


#################################### base variables (no systs)
law run MergePrePlotWrapper --version prod_250516_base_noSyst  --MergeCategorization-version prod_250516 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault \
  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags base --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics False  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 3  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0,request_memory=2.5G' --PrePlotWrapper-auto-request-memory False --PrePlot-tasks-per-job 3 \
  --workers 40 --PrePlot-parallel-jobs 5


law run RunPlots --version prod_250516_nice/base  --mode plot --MergePrePlot-version prod_250516_base_noSyst --featureHistogram-feature-tags base --base-feature-tags base --FeaturePlot-store-systematics False --FeatureHistogram-store-systematics False --FeaturePlot-plot-systematics False \
  --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot  --do-ZZ True --do-ZbbHtt False --do-ZttHbb False --workers 10 --do-base-variables --do-DNN False --do-qcd-CR --years 2018 
