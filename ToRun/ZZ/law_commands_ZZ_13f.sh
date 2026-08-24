############## fixed HHKinFit resolution in data












######################################################################################################## fixed HHKinFit resolution in data
# preocedure
# run Categorization, DNN, PrePlot for *data* only
# link PrePlot simulation to old one
# rerun everything from FeaturehIstogram (both non-res & res)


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



law run CategorizationDNNBatchWrapper --version prod_250516_kinfit_fixResolutionData --dataset-tags hpsData --config-name bul_${YEAR}_ZbbHtt_v12 \
 --PreprocessRDF-version prod_250516 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G,priority=-30' --CategorizationDNNBatchRunner-poll-interval 10 --CategorizationDNNBatchRunner-parallel-jobs 20 --workers 30 

law run CategorizationDNNBatchWrapper --version prod_250516_kinfit_fixResolutionData --dataset-tags hpsData --config-name bul_${YEAR}_ZttHbb_v12 \
 --PreprocessRDF-version prod_250516 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --systematic-names central \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G,priority=-30' --CategorizationDNNBatchRunner-poll-interval 10 --CategorizationDNNBatchRunner-parallel-jobs 20 --workers 30

law run MergeCategorizationWrapper --version prod_250516_kinfit_fixResolutionData --PreprocessRDF-version prod_250516  --config-name bul_${YEAR}_ZbbHtt_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
 --dataset-tags hpsData  \
  --workers 10
law run MergeCategorizationWrapper --version prod_250516_kinfit_fixResolutionData --PreprocessRDF-version prod_250516  --config-name bul_${YEAR}_ZttHbb_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau  \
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

law run MergePrePlotWrapper --version prod_250516_kinfit_fixResolutionData_v5  --MergeCategorization-version prod_250516_kinfit_fixResolutionData --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
 --dataset-tags hpsData --skip-dataset-tags nonDefault \
  --category-names ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 5 \
  --workers 40 --PrePlot-parallel-jobs 5
law run MergePrePlotWrapper --version prod_250516_kinfit_fixResolutionData_v5  --MergeCategorization-version prod_250516_kinfit_fixResolutionData --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZttHbb_v12 \
 --dataset-tags hpsData --skip-dataset-tags nonDefault \
  --category-names ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 5 \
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


for process_dir in /data_CMS/cms/cuisset/cmt/*PrePlot/bul_${YEAR}_ZbbHtt_v12/*; do
  for category in cat_ZbbHtt_OC90_resolved_1b_HPSTau cat_ZbbHtt_OC90_resolved_2b_HPSTau cat_ZbbHtt_OC90_boosted_bb_boostedTau cat_ZbbHtt_OC90_boosted_bb_HPSTau; do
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
for process_dir in /data_CMS/cms/cuisset/cmt/*PrePlot/bul_${YEAR}_ZttHbb_v12/*; do
  for category in cat_ZttHbb_OC90_resolved_1b_HPSTau cat_ZttHbb_OC90_resolved_2b_HPSTau cat_ZttHbb_OC90_boosted_bb_boostedTau cat_ZttHbb_OC90_boosted_bb_HPSTau; do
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

law run FeatureHistogramWrapper --version prod_250516_fixEC_dnnRes_v18 --MergePrePlot-version prod_250516_kinfit_fixResolutionData_v5 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True  --workers 6

law run FeatureHistogramWrapper --version prod_250516_fixEC_dnnRes_v18 --MergePrePlot-version prod_250516_kinfit_fixResolutionData_v5 --PrePlot-no-run  --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True   --workers 4
law run FeatureHistogramWrapper --version prod_250516_fixEC_dnnRes_v18 --MergePrePlot-version prod_250516_kinfit_fixResolutionData_v5 --PrePlot-no-run  --config-name bul_${YEAR}_ZttHbb_v12 \
 --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_500bv  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --FeatureHistogram-from-merge-preplot True   --workers 4


################## datacards DNN

# ZZ 
law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio --CreateDatacards-float-bkg-norm-boosted 2016  --version prod_250516_fixEC_dnnRes_v18_cards_v49_smooth_floatBoosted --version-template prod_250516_fixEC_dnnRes_v18_cards_v49_smooth_floatBoosted/M__MASS__ --FeatureHistogram-version prod_250516_fixEC_dnnRes_v18 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000  \
  --feature-names-template dnn_ZZbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --FeatureHistogram-pre-rebin  --CreateDatacards-merge-bins False --FeaturePlot-merge-bins False --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True  --FeatureHistogram-hide-data False --FeaturePlot-hide-data False \
 --CreateDatacards-do-qcd --FeatureHistogram-do-qcd --FeaturePlot-do-qcd  --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False --CreateDatacards-qcd-uncertainty-poisson --FeatureHistogram-qcd-uncertainty-poisson --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot   --workers 5 \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_res_auto \
  --FeaturePlot-blinded --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png  --FeaturePlot-log-y True  --workers 8
  
# ZbbHtt
law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio --CreateDatacards-float-bkg-norm-boosted 2016  --version prod_250516_fixEC_dnnRes_v18_cards_v48_smooth_floatBoosted --version-template prod_250516_fixEC_dnnRes_v18_cards_v48_smooth_floatBoosted/M__MASS__ --FeatureHistogram-version prod_250516_fixEC_dnnRes_v18 --config-name bul_${YEAR}_ZbbHtt_v12  \
 --resonant-masses 500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000  \
  --feature-names-template dnn_ZHbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --dataset-names-after-skip-template ZprimeToZH_ZToBB_HToTauTau_M__MASS__,ZprimeToZH_ZToTauTau_HToBB_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --FeatureHistogram-pre-rebin  --CreateDatacards-merge-bins False --FeaturePlot-merge-bins False --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True  --FeatureHistogram-hide-data False --FeaturePlot-hide-data False \
 --CreateDatacards-do-qcd --FeatureHistogram-do-qcd --FeaturePlot-do-qcd  --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False --CreateDatacards-qcd-uncertainty-poisson --FeatureHistogram-qcd-uncertainty-poisson --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot   --workers 5 \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_res_auto \
  --FeaturePlot-blinded --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png  --FeaturePlot-log-y True  --workers 5
# ZttHbb
law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio --CreateDatacards-float-bkg-norm-boosted 2016  --version prod_250516_fixEC_dnnRes_v18_cards_v48_smooth_floatBoosted --version-template prod_250516_fixEC_dnnRes_v18_cards_v48_smooth_floatBoosted/M__MASS__ --FeatureHistogram-version prod_250516_fixEC_dnnRes_v18 --config-name bul_${YEAR}_ZttHbb_v12  \
 --resonant-masses 500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000  \
  --feature-names-template dnn_ZHbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --dataset-names-after-skip-template ZprimeToZH_ZToTauTau_HToBB_M__MASS__,ZprimeToZH_ZToBB_HToTauTau_M__MASS__ --merge-bins-signal-template Zprime_Zh_Ztautauhbb_M__MASS__  --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --FeatureHistogram-pre-rebin  --CreateDatacards-merge-bins False --FeaturePlot-merge-bins False --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True  --FeatureHistogram-hide-data False --FeaturePlot-hide-data False \
 --CreateDatacards-do-qcd --FeatureHistogram-do-qcd --FeaturePlot-do-qcd  --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False --CreateDatacards-qcd-uncertainty-poisson --FeatureHistogram-qcd-uncertainty-poisson --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot   --workers 5 \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_res_auto \
  --FeaturePlot-blinded --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png  --FeaturePlot-log-y True  --workers 5





############################################################################################################################################################
############################################################################## NON-RESONANT #######################################
############################################################################################################################################################
# law run FeatureHistogramWrapper --version prod_250516_fixEC_dnnNonRes_v6 --MergePrePlot-version prod_250516_fixEC_v3 --PrePlot-no-run --config-name bul_${YEAR}_ZZ_v12 \
#  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
#  --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-feature-tags dnn_nonres --FeatureHistogram-process-group-name datacard_zz \
#   --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --MergePrePlot-store-systematics True --FeatureHistogram-store-systematics True  --workers 10

# prod_250516_fixEC_dnnNonRes_v9 has fixed normalization of some bkgs with Higgs
# prod_250516_fixEC_dnnNonRes_v18-19 (and possibly some before) have bugged smoothing/lnN
# prod_250516_fixEC_dnnNonRes_v40_smooth_floatBoosted has new FeatureHistogram with pre-rebin (though cards were not rebinned) -> prod_250516_fixEC_dnnNonRes_v41_smooth_floatBoosted is the cards version to use
# prod_250516_fixEC_dnnNonRes_v42_smooth has small adjustments on correlations of nuisances
# prod_250516_fixEC_dnnNonRes_v43_smooth_floatBoosted uses prod_250516_kinfit_fixResolutionData_v5 PrePlot, prod_250516_fixEC_dnnNonRes_v43 FeatureHistogram
# v44, v46 are bugged
# prod_250516_fixEC_dnnNonRes_v47_smooth_floatBoosted has additional boostedTau ttbar top pt uncertainty

law run CreateDatacardsWrapper --CreateDatacards-float-bkg-norm-boosted 2016 --CreateDatacards-replace-shape-lnN True   --CreateDatacards-smooth-templates ratio  --version prod_250516_fixEC_dnnNonRes_v47_smooth_floatBoosted --FeaturePlot-version prod_250516_fixEC_dnnNonRes_v43 --FeatureHistogram-version prod_250516_fixEC_dnnNonRes_v43 --MergePrePlot-version prod_250516_kinfit_fixResolutionData_v5  --config-name bul_${YEAR}_ZZ_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_auto  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --CreateDatacards-merge-bins False --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data False --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogram-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogram-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogram-from-merge-preplot --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson  --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZZbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_auto \
 --FeaturePlot-merge-bins False  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10

# For ZH merging the 4 eras for boosted is needed for fit stability. floating 2016 bkg norm does not change much, seems a bit better floating though
law run CreateDatacardsWrapper  --CreateDatacards-replace-shape-lnN True --CreateDatacards-smooth-templates ratio --CreateDatacards-float-bkg-norm-boosted 2016 --version prod_250516_fixEC_dnnNonRes_v47_smooth_floatBoosted --FeaturePlot-version prod_250516_fixEC_dnnNonRes_v43 --FeatureHistogram-version prod_250516_fixEC_dnnNonRes_v43 --MergePrePlot-version prod_250516_kinfit_fixResolutionData_v5 --config-name bul_${YEAR}_ZbbHtt_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --CreateDatacards-feature-names dnn_ZHbbtt_500bv \
 --CreateDatacards-process-group-name datacard_auto  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --CreateDatacards-merge-bins False --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data False --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogram-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogram-from-merge-preplot --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZHbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_auto \
 --FeaturePlot-merge-bins False  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10
law run CreateDatacardsWrapper  --CreateDatacards-replace-shape-lnN True --CreateDatacards-smooth-templates ratio --CreateDatacards-float-bkg-norm-boosted 2016 --version prod_250516_fixEC_dnnNonRes_v47_smooth_floatBoosted --FeaturePlot-version prod_250516_fixEC_dnnNonRes_v43 --FeatureHistogram-version prod_250516_fixEC_dnnNonRes_v43 --MergePrePlot-version prod_250516_kinfit_fixResolutionData_v5 --config-name bul_${YEAR}_ZttHbb_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --CreateDatacards-feature-names dnn_ZHbbtt_500bv \
 --CreateDatacards-process-group-name datacard_auto  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-pre-rebin --CreateDatacards-merge-bins False --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data False --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogram-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogram-from-merge-preplot --FeatureHistogram-pre-rebin --FeatureHistogram-qcd-uncertainty-poisson --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZHbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_auto \
 --FeaturePlot-merge-bins False  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10




