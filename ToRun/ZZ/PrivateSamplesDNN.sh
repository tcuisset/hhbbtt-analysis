# BoostedTaus 5th prod (fix e-tau trigger)
# prod_250314 : fix etau trigger
# prod_250315 : tight DeepTauVsEle in etau channel + bjet eta cut fix for 2016
cd /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/frameworkJobs && source setup.sh
YEAR=2018


### Summary
###### ZZ
## inclusive
# total ~300k
# 2018 : 172k + 119k
# 2017,16,HIPM : 13k each

## boosted VpT>200
# total ~450k
# 2018 : 132k*3 +9k =  400k
# 2017,16,HIPM : 18k each

####### ZttHbb
# total 160k
# 40k per year


########## NOTES
## preprocess

# preplot
# res1b tt_sl tt_fh tt_dl  dy_ptz1/2/3 st_tw_top st_tw_antitop st_top st_antitop tth_tautau take more than 2 hours on condor

# categories ZZ_EC90_resolved_1b_boostedTau,ZZ_EC90_resolved_2b_boostedTau,ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau
# systematics : jec_1 jer tes met_unclustered ele_scale ele_resolution
# 16 systematics : total 1+2*16 = 33 systs

# central only
law run PreprocessRDFWrapper --version prod_250315 --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names zz_bbtt_dnnTraining,zz_bbtt_vptFilter_dnnTraining --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central \
  --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 15  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.5G,+SingularityCmd = "/grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/framework/el7_container"' \
  --PreprocessRDF-retries 0 --PreprocessRDF-parallel-jobs 150 --workers 40 --PreprocessRDF-tasks-per-job 4

# systs
law run PreprocessRDFWrapper --version prod_250315 --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names zz_bbtt_dnnTraining,zz_bbtt_vptFilter_dnnTraining --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central,tes,jec_9,jec_10,jec_11,jec_1,met_unclustered \
 --workers 10



law run PreprocessRDFWrapper --version prod_250315 --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names tt_ht600,tt_ht800,tt_ht1200 --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central,tes,jec_9,jec_10,jec_11,jec_1,met_unclustered \
 --workers 5

law run PreprocessRDFWrapper --version prod_250315_test1 --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names tt_ht600 --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central,tes,jec_9,jec_10,jec_11,jec_1,met_unclustered \
 --workers 5

# Y=16_HIPM
# cp /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/frameworkJobs/nanoaod_base_analysis/data/tmp/bul_20${Y}_ZZ_v12/data_met_*.txt /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/frameworkJobs/nanoaod_base_analysis/data/tmp/bul_20${Y}_ZbbHtt_v12/
# cp /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/frameworkJobs/nanoaod_base_analysis/data/tmp/bul_20${Y}_ZZ_v12/data_met_*.txt /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/frameworkJobs/nanoaod_base_analysis/data/tmp/bul_20${Y}_ZttHbb_v12/
# cp /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/frameworkJobs/nanoaod_base_analysis/data/tmp/bul_20${Y}_ZZ_v12/data_*.txt /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/frameworkJobs/nanoaod_base_analysis/data/tmp/bul_20${Y}_ZbbHtt_v12/
# cp /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/frameworkJobs/nanoaod_base_analysis/data/tmp/bul_20${Y}_ZZ_v12/data_*.txt /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/frameworkJobs/nanoaod_base_analysis/data/tmp/bul_20${Y}_ZttHbb_v12/

# ZbbHtt
law run PreprocessRDFWrapper --version prod_250315 --category-name base_selection --config-name bul_${YEAR}_ZbbHtt_v12 \
 --dataset-names zh_zbb_htt_dnnTraining,zh_zbb_htt_vptFilter_dnnTraining --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central,tes,jec_9,jec_10,jec_11,jec_1,met_unclustered \
 --workers 5
## ZttHbb
law run PreprocessRDFWrapper --version prod_250315 --category-name base_selection --config-name bul_${YEAR}_ZttHbb_v12 \
 --dataset-names zh_ztt_hbb_dnnTraining,zh_ztt_hbb_vptFilter_dnnTraining --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central,tes,jec_9,jec_10,jec_11,jec_1,met_unclustered \
 --workers 5 --split-syst-group 5



############################################################################# DNN SAMPLES
# main systs : tes,jec_9,jec_10,jec_11,jec_1,met_unclustered
# skipping ele systs 
# --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered

# ,tt_ht600,tt_ht800,tt_ht1200
law run CategorizationWrapper --version prod_250315b --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection  --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
  --dataset-names zz_bbtt_dnnTraining,zz_bbtt_vptFilter_dnnTraining --Categorization-feature-modules-file modulesrdf_DNN --Categorization-keep-and-drop-file keep_and_drop_file_DNN --category-names ZZ_elliptical_cut_90_DNNtraining  \
  --systematic-names central,tes,jec_9,jec_10,jec_11,jec_1,met_unclustered \
     --Categorization-workflow htcondor --Categorization-htcondor-scheduler llrt3condor.in2p3.fr --Categorization-transfer-logs --Categorization-poll-interval 10 --Categorization-submission-threads 1 --Categorization-avoid-vms False  \
 --Categorization-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=1,T3queue=long,WNTag=el9,request_memory=2G,+SingularityCmd = "/grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/framework/el7_container"' \
  --Categorization-retries 0 --Categorization-tasks-per-job 5 --workers 30 


law run CategorizationWrapper --version prod_250315b_madHT --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection  --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
  --dataset-names tt_ht600,tt_ht800,tt_ht1200,tt_sl,tt_fh,tt_dl --Categorization-feature-modules-file modulesrdf_DNN --Categorization-keep-and-drop-file keep_and_drop_file_DNN --category-names ZZ_elliptical_cut_90_DNNtraining  \
  --systematic-names central --workers 30



############################################################################# DNN TRAINING SAMPLES
# main systs : tes,jec_9,jec_10,jec_11,jec_1,met_unclustered
# skipping ele systs 
# --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered


# prod_250315c is DNN training samples done on 15/04/25
# prod_250315_DNN_0425 is bugged (missing event nb)
# prod_250315_DNN_0425b is same but with event
law run CategorizationWrapper --version prod_250315_DNN_0425b --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection  --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
  --skip-dataset-tags data,nonDefault --dataset-names-after-skip zz_bbtt_dnnTraining,zz_bbtt_vptFilter_dnnTraining --Categorization-feature-modules-file modulesrdf_DNN --Categorization-keep-and-drop-file keep_and_drop_file_DNN --category-names ZZ_elliptical_cut_90_DNNtraining   \
     --Categorization-workflow htcondor --Categorization-htcondor-scheduler llrt3condor.in2p3.fr --Categorization-transfer-logs --Categorization-poll-interval 5 --Categorization-submission-threads 1 --Categorization-avoid-vms False  \
 --Categorization-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-1,T3queue=short,WNTag=el9,request_memory=2G' \
  --Categorization-retries 0 --Categorization-tasks-per-job 13  --workers 20
# --systematic-names central,tes,jec_9,jec_10,jec_11,jec_1,met_unclustered


law run CategorizationWrapper --version prod_250315_DNN_0425b --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection  --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
  --dataset-names tt_ht600,tt_ht800,tt_ht1200,tt_sl_tt_fh,tt_dl --Categorization-feature-modules-file modulesrdf_DNN --Categorization-keep-and-drop-file keep_and_drop_file_DNN --category-names ZZ_elliptical_cut_90_DNNtraining \
  --systematic-names central --workers 10


# ZbbHtt
law run CategorizationWrapper --version prod_250315_DNN_0425b --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection  --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
  --skip-dataset-tags data,nonDefault --Categorization-feature-modules-file modulesrdf_DNN --Categorization-keep-and-drop-file keep_and_drop_file_DNN --category-names ZbbHtt_EC90_DNNtraining --systematic-names central,tes,jec_9,jec_10,jec_11,jec_1,met_unclustered  \
     --Categorization-workflow htcondor --Categorization-htcondor-scheduler llrt3condor.in2p3.fr --Categorization-transfer-logs --Categorization-poll-interval 5 --Categorization-submission-threads 1 --Categorization-avoid-vms False  \
 --Categorization-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-1,T3queue=short,WNTag=el9,request_memory=2G' \
  --Categorization-retries 0 --Categorization-tasks-per-job 7 --Categorization-parallel-jobs 30  --workers 40  --skip-dataset-names tt_sl,tt_dl,tt_fh,tt_ht600,tt_ht800,tt_ht1200 --dataset-names-after-skip zh_zbb_htt_dnnTraining,zh_zbb_htt_vptFilter_dnnTraining



law run CategorizationWrapper --version prod_250315_DNN_0425b --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection  --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
  --Categorization-feature-modules-file modulesrdf_DNN --Categorization-keep-and-drop-file keep_and_drop_file_DNN --category-names ZbbHtt_EC90_DNNtraining --systematic-names central,tes,jec_9,jec_10,jec_11,jec_1,met_unclustered   \
    --workers 5  --dataset-names zh_zbb_htt_dnnTraining,zh_zbb_htt_vptFilter_dnnTraining
law run CategorizationWrapper --version prod_250315_DNN_0425b --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection  --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
   --Categorization-feature-modules-file modulesrdf_DNN --Categorization-keep-and-drop-file keep_and_drop_file_DNN --category-names ZbbHtt_EC90_DNNtraining --systematic-names central  \
    --workers 10  --dataset-names tt_sl,tt_dl,tt_fh,tt_ht600,tt_ht800,tt_ht1200



# ZttHbb
law run CategorizationWrapper --version prod_250315_DNN_0425b --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection  --PreprocessRDF-no-run --config-name bul_${YEAR}_ZttHbb_v12 \
  --skip-dataset-tags data,nonDefault --Categorization-feature-modules-file modulesrdf_DNN --Categorization-keep-and-drop-file keep_and_drop_file_DNN --category-names ZttHbb_EC90_DNNtraining --systematic-names central,tes,jec_9,jec_10,jec_11,jec_1,met_unclustered  \
     --Categorization-workflow htcondor --Categorization-htcondor-scheduler llrt3condor.in2p3.fr --Categorization-transfer-logs --Categorization-poll-interval 5 --Categorization-submission-threads 1 --Categorization-avoid-vms False  \
 --Categorization-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-1,T3queue=short,WNTag=el9,request_memory=2G' \
  --Categorization-retries 0 --Categorization-tasks-per-job 13 --Categorization-parallel-jobs 30  --workers 40  --skip-dataset-names tt_sl,tt_dl,tt_fh,tt_ht600,tt_ht800,tt_ht1200 --dataset-names-after-skip zh_ztt_hbb_dnnTraining,zh_ztt_hbb_vptFilter_dnnTraining

law run CategorizationWrapper --version prod_250315_DNN_0425b --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection  --PreprocessRDF-no-run --config-name bul_${YEAR}_ZttHbb_v12 \
   --Categorization-feature-modules-file modulesrdf_DNN --Categorization-keep-and-drop-file keep_and_drop_file_DNN --category-names ZttHbb_EC90_DNNtraining --systematic-names central  \
    --workers 10  --dataset-names tt_sl,tt_dl,tt_fh,tt_ht600,tt_ht800,tt_ht1200


{
  "tt_ht600": 1.4,
  "tt_ht800": 0.56,
  "tt_ht1200": 0.099,
  "zh_hbb_zll": 0.0482,
  "zh_htt": 0.054,
  "wjets_ht1": 61526.7,
  "wjets_ht2": 1244.0,
  "wjets_ht3": 337.8,
  "wjets_ht4": 44.93,
  "wjets_ht5": 11.19,
  "wjets_ht6": 4.926,
  "wjets_ht7": 1.152,
  "wjets_ht8": 0.0002507,
  "dy": 6424.0,
  "dy_ptz1": 6424.0,
  "dy_ptz2": 6424.0,
  "dy_ptz3": 6424.0,
  "dy_ptz4": 6424.0,
  "dy_ptz5": 6424.0,
  "dy_ptz6": 6424.0,
  "dy_0j": 6424.0,
  "dy_1j": 6424.0,
  "dy_2j": 6424.0,
  # "dy_ptz1": 1485.0,
  # "dy_ptz2": 397.4,
  # "dy_ptz3": 97.2,
  # "dy_ptz4": 3.701,
  # "dy_ptz5": 0.5086,
  # "dy_ptz6": 0.040981055,
  # "dy_0j": 5090.0,
  # "dy_1j": 983.5,
  # "dy_2j": 353.6,
  "ewk_z": 6.215,
  "ewk_wplus": 39.05,
  "ewk_wminus": 32.05,
  "tt_dl": 88.29,
  "tt_sl": 365.34,
  "tt_fh": 377.96,
  "st_tw_antitop": 35.85,
  "st_tw_top": 35.85,
  "st_antitop": 80.95,
  "st_top": 136.02,
  "zz_dl": 1.26,
  "zz_fh": 3.262,
  "zz_lnu": 0.564,
  "zz_qnu": 4.07,
  "wz_lllnu": 4.43,
  "wz_lnuqq": 10.71,
  "wz_llqq": 5.595,
  "wz_lnununu": 3.414,
  "ww_llnunu": 12.178,
  "ww_lnuqq": 49.997,
  "ww_qqqq": 51.723,
  "zzz": 0.0147,
  "wzz": 0.057,
  "www": 0.209,
  "wwz": 0.168,
  "ttw_lnu": 0.2043,
  "ttw_qq": 0.4062,
  "ttww": 0.00698,
  "ttwz": 0.002441,
  "ttwh": 0.00158,
  "ttzh": 0.00154,
  "ttz_llnunu": 0.2529,
  "ttz_qq": 0.5297,
  "ttzz": 0.001386,
  "wminush_htt": 0.0334,
  "wplush_htt": 0.05268,
  "tth_bb": 0.2953,
  "tth_tautau": 0.031805,
  "ggH_ZZ": 28.87,
  "ggf_sm": 0.002268
}

{
  "zz_sl": 2.389,
  "wjets_ht1": 61526.7,
  "wjets_ht2": 1244.0,
  "wjets_ht3": 337.8,
  "wjets_ht4": 44.93,
  "wjets_ht5": 11.19,
  "wjets_ht6": 4.926,
  "wjets_ht7": 1.152,
  "wjets_ht8": 0.0002507,
  "dy": 6424.0,
  "dy_ptz1": 6424.0,
  "dy_ptz2": 6424.0,
  "dy_ptz3": 6424.0,
  "dy_ptz4": 6424.0,
  "dy_ptz5": 6424.0,
  "dy_ptz6": 6424.0,
  "dy_0j": 6424.0,
  "dy_1j": 6424.0,
  "dy_2j": 6424.0,
// "dy_ptz1": 1485.0,
// "dy_ptz2": 397.4,
// "dy_ptz3": 97.2,
// "dy_ptz4": 3.701,
// "dy_ptz5": 0.5086,
// "dy_ptz6": 0.040981055,
// "dy_0j": 5090.0,
// "dy_1j": 983.5,
// "dy_2j": 353.6,
  "ewk_z": 6.215,
  "ewk_wplus": 39.05,
  "ewk_wminus": 32.05,
  "tt_dl": 88.29,
  "tt_sl": 365.34,
  "tt_fh": 377.96,
  "st_tw_antitop": 35.85,
  "st_tw_top": 35.85,
  "st_antitop": 80.95,
  "st_top": 136.02,
  "zz_dl": 1.26,
  "zz_fh": 3.262,
  "zz_lnu": 0.564,
  "zz_qnu": 4.07,
  "wz_lllnu": 4.43,
  "wz_lnuqq": 10.71,
  "wz_llqq": 5.595,
  "wz_lnununu": 3.414,
  "ww_llnunu": 12.178,
  "ww_lnuqq": 49.997,
  "ww_qqqq": 51.723,
  "zzz": 0.0147,
  "wzz": 0.057,
  "www": 0.209,
  "wwz": 0.168,
  "ttw_lnu": 0.2043,
  "ttw_qq": 0.4062,
  "ttww": 0.00698,
  "ttwz": 0.002441,
  "ttwh": 0.00158,
  "ttzh": 0.00154,
  "ttz_llnunu": 0.2529,
  "ttz_qq": 0.5297,
  "ttzz": 0.001386,
  "wminush_htt": 0.0334,
  "wplush_htt": 0.05268,
  "tth_bb": 0.2953,
  "tth_tautau": 0.031805,
  "ggH_ZZ": 28.87,
  "ggf_sm": 0.002268
}