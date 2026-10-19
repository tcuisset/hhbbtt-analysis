
# different options:
# 1) bare minimum: just process new XToYY signal without changing anything, ignoring different mY and treating as X->ZZ signal
# 2) update kinfit: run kinfit with all different Y masses for data & MC, then input the correct kinfit into DNN: 2D parametrized DNN in mX,mY for all data & MC
# 3) also retrain DNN


YEAR=2018
law run PreprocessRDFWrapper --version prod_260830c --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags XToYY --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central \
 --workers 15



############## OPTION 1

law run CategorizationDNNBatchWrapper --version prod_260830c_option1  --dataset-tags XToYY --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_260830c --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G'\
  --CategorizationDNNBatchRunner-poll-interval 2 --CategorizationDNNBatchRunner-parallel-jobs 30  --CategorizationDNNBatchRunner-branch-chunking 1 --workers 40 --CategorizationDNNBatchRunner-ignore-submission
law run MergeCategorizationWrapper --version prod_260830c_option1 --PreprocessRDF-version prod_260830c  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names  ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --dataset-tags XToYY  \
  --workers 10




##################################### DATACARDS

# need to split resolved/boostedtau : reatrained DNN boostedTau only exists for boostedTau....
law run MergePrePlotWrapper --version prod_260830c_option1  --MergeCategorization-version prod_260830c_option1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags XToYY  \
  --category-names ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_500bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 20
law run MergePrePlotWrapper --version prod_260830c_option1  --MergeCategorization-version prod_260830c_option1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags XToYY  \
  --category-names ZZ_EC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_retrained --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 20





### for rebinning computation
law run FeatureHistogramWrapper --version prod_260830c_option1_noRebin_v3 --MergePrePlot-version prod_260830c_option1 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeatureHistogram-store-systematics False  \
 --FeatureHistogram-dataset-tags XToYY --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd False --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin False --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True
law run FeatureHistogramWrapper --version prod_260830c_option1_noRebin_v3 --MergePrePlot-version prod_260830c_option1 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --FeatureHistogram-store-systematics False  \
 --FeatureHistogram-dataset-tags XToYY --FeatureHistogram-feature-tags dnn_res_retrained_100b  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd False --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin False --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 5
#


### copy magic
# inside a PrePlot file, copy the directories and histogram names named according to eg dnn_ZZ_retrainedBoosted_100b_M260 into dnn_XToYY_MX260_MY100
# histograms get clone across all values of mY as well (it is a bit of waste but no way to make alias in TFile afaik)
# then we can run FeatureHistogram without any further hacks

source setup.sh
COMMON="--source-masses 200 400 600 800 1000 1500  --target-my 80 91 100 150 200 300 400 --production prod_260830c_option1 --year 2018"
python3 studies/update_xToyy_dnn_histograms.py \
  $COMMON --categories cat_ZZ_EC90_resolved_2b_HPSTau cat_ZZ_EC90_resolved_1b_HPSTau cat_ZZ_EC90_boosted_bb_HPSTau --feature-prefix dnn_ZZbbtt_500bv &
# bkg: different prods for resolved and boosted-HPS and boostedTau
python3 studies/update_xToyy_dnn_histograms.py \
  $COMMON --categories cat_ZZ_EC90_resolved_2b_HPSTau cat_ZZ_EC90_resolved_1b_HPSTau --feature-prefix dnn_ZZbbtt_500bv --production-bkg prod_250516_kinfit_fixResolutionData_v5 &
python3 studies/update_xToyy_dnn_histograms.py \
  $COMMON --categories cat_ZZ_EC90_boosted_bb_HPSTau --feature-prefix dnn_ZZbbtt_500bv --production-bkg prod_250516_v7 &


wait

python3 studies/update_xToyy_dnn_histograms.py \
  $COMMON --categories cat_ZZ_EC90_boosted_bb_boostedTau --feature-prefix dnn_ZZ_retrainedBoosted_100b   &
python3 studies/update_xToyy_dnn_histograms.py \
  $COMMON --categories cat_ZZ_EC90_boosted_bb_boostedTau --feature-prefix dnn_ZZ_retrainedBoosted_100b  --production-bkg prod_251029_systs_DNNretrained_v2 &



# ZZ_EC90_boosted_bb_boostedTau has to be done separately because we have reduced set of backgrounds (limitedBoostedTau). boosted_HPS done separately because we have no preplot for met dataset for the latest version with improved pnet treatment
law run FeatureHistogramWrapper --version prod_260830c_option1_v4 --MergePrePlot-version prod_260830c_option1 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-dataset-tags limitedBoostedTau,met,XToYY --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_XToYY  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd True --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 20
law run FeatureHistogramWrapper --version prod_260830c_option1_v4 --MergePrePlot-version prod_260830c_option1 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets,resSignal,met --FeatureHistogram-feature-tags dnn_XToYY  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd True --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 20
law run FeatureHistogramWrapper --version prod_260830c_option1_v4 --MergePrePlot-version prod_260830c_option1 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets,resSignal,met --FeatureHistogram-feature-tags dnn_XToYY  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd True --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 20



    

# ZZ 
ZZ_EC90_boosted_bb_HPSTau ZZ_EC90_boosted_bb_boostedTau
# here again separately for boostedTau
law run CreateDatacardsXToYYWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio  --version prod_260830c_option1_v4 --version-template prod_260830c_option1_v4/MX__MASS_MX__MY__MASS_MY__ --FeatureHistogram-version prod_260830c_option1_v4 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,80:800,80:800,91:1500,91:400,100:800,100:1500,100:800,150:1500,150:600,200:800,200:1000,200:1500,200:1500,300:1500,400  \
  --feature-names-template dnn_XToYY_MX__MASS_MX___MY__MASS_MY__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_XToYY \
  --CreateDatacards-dataset-tags limitedBoostedTau,met,XToYY --CreateDatacards-skip-dataset-tags nonResOnly,nonDefault,badWjets,resSignal,XToYY --dataset-names-after-skip-template ggXToYYbbtt_MX__MASS_MX___MY__MASS_MY__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-dataset-tags limitedBoostedTau,met,XToYY  --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets,resSignal \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZZ_EC90_boosted_bb_boostedTau  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --FeatureHistogram-pre-rebin  --CreateDatacards-merge-bins False --FeaturePlot-merge-bins False --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True  --FeatureHistogram-hide-data False --FeaturePlot-hide-data False \
 --CreateDatacards-do-qcd --FeatureHistogram-do-qcd --FeaturePlot-do-qcd  --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False --CreateDatacards-qcd-uncertainty-poisson --FeatureHistogram-qcd-uncertainty-poisson --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot   --workers 5 \
 --make-plots --FeaturePlot-dataset-tags limitedBoostedTau,met,XToYY --FeaturePlot-skip-dataset-tags nonResOnly,nonDefault,badWjets,resSignal --FeaturePlot-process-group-name datacard_res_auto \
  --FeaturePlot-blinded --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png  --FeaturePlot-log-y True  --workers 8
law run CreateDatacardsXToYYWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio  --version prod_260830c_option1_v4 --version-template prod_260830c_option1_v4/MX__MASS_MX__MY__MASS_MY__ --FeatureHistogram-version prod_260830c_option1_v4 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,80:800,80:800,91:1500,91:400,100:800,100:1500,100:800,150:1500,150:600,200:800,200:1000,200:1500,200:1500,300:1500,400  \
  --feature-names-template dnn_XToYY_MX__MASS_MX___MY__MASS_MY__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_XToYY \
  --CreateDatacards-skip-dataset-tags nonResOnly,nonDefault,badWjets,resSignal,XToYY --dataset-names-after-skip-template ggXToYYbbtt_MX__MASS_MX___MY__MASS_MY__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets,resSignal \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --FeatureHistogram-pre-rebin  --CreateDatacards-merge-bins False --FeaturePlot-merge-bins False --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True  --FeatureHistogram-hide-data False --FeaturePlot-hide-data False \
 --CreateDatacards-do-qcd --FeatureHistogram-do-qcd --FeaturePlot-do-qcd  --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False --CreateDatacards-qcd-uncertainty-poisson --FeatureHistogram-qcd-uncertainty-poisson --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot   --workers 5 \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,nonDefault,badWjets,resSignal --FeaturePlot-process-group-name datacard_res_auto \
  --FeaturePlot-blinded --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png  --FeaturePlot-log-y True  --workers 8




############################################# PLOTS

# Background input versions and the complete cat plotting recipe:
# ToRun/XToYY/commands_XToYY_cat.sh

law run MergePrePlotWrapper --version prod_260830c_testPrePlot  --MergeCategorization-version prod_260830c_option1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags XToYY  \
  --category-names ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cat --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 20
