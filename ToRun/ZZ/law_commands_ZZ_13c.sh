############## fixing boosted elliptical cut (13b) &&&& removing QCDscale norm effect (keeping shape only) for signals

################################################################################################################################################################################################################################################################################################################################################
################################################################################################################ PrePlot
################################################################################################################################################################################################################################
# versions: 
# -prod_250516_fixEC : fix to elliptical cut (categorization was rerun for boosted categories)
# - prod_250516_fixEC_v2 : first working preplot for fixEC
# - prod_250516_fixEC_v3 : clamp DNN values to [0, 1] to correct some problems in DNN values
# - prod_250516_fixEC_v4 : remove QCDscale norm effect from signal


# law run MergePrePlotWrapper --version prod_250516_fixEC_v4  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
#  --dataset-tags signal \
#   --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
#   --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
#   --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True  
  


law run MergePrePlotWrapper --version prod_250516_fixEC_v4  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags signal --skip-dataset-tags nonDefault \
  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 40 --PrePlot-parallel-jobs 5

law run MergePrePlotWrapper --version prod_250516_fixEC_v4  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
 --skip-dataset-tags nonDefault \
  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 4  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 5 \
  --workers 15 --PrePlot-parallel-jobs 5
law run MergePrePlotWrapper --version prod_250516_fixEC_v4  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZttHbb_v12 \
 --skip-dataset-tags nonDefault \
  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True --workers 5 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 4  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 5 \
  --workers 20 --PrePlot-parallel-jobs 5


###### linking backgrounds(they did not change) after running SIGNAL!!!!
# /grid_mnt/data__data.polcms/cms/cuisset/cmt/MergeCategorization/bul_2018_ZZ_v12/dy_ptz5/cat_ZZ_EC90_resolved_2b_HPSTau/prod_250516

for process_dir in /data_CMS/cms/cuisset/cmt/*PrePlot/bul_${YEAR}_ZZ_v12/*; do
  for category in cat_ZZ_EC90_boosted_bb_boostedTau cat_ZZ_EC90_boosted_bb_HPSTau cat_ZZ_EC90_resolved_2b_HPSTau cat_ZZ_EC90_resolved_1b_HPSTau; do
        cd $process_dir
        if [ -d $category ]; then
          if [ ! -d $category/prod_250516_fixEC_v4 ]; then
            echo "Linking in " $(pwd) 
            cd $category
              ln -s prod_250516_fixEC_v3 prod_250516_fixEC_v4
          else 
              echo "Skipping already existing " $process_dir
          fi
        fi
  done 
done
# # Zbb
# for process_dir in /data_CMS/cms/cuisset/cmt/*PrePlot/bul_${YEAR}_ZbbHtt_v12/*; do
#   for category in cat_ZbbHtt_OC90_boosted_bb_boostedTau cat_ZbbHtt_OC90_boosted_bb_HPSTau cat_ZbbHtt_OC90_resolved_1b_HPSTau cat_ZbbHtt_OC90_resolved_2b_HPSTau; do
#         cd $process_dir
#         if [ -d $category ]; then
#           if [ ! -d $category/prod_250516_fixEC_v4 ]; then
#             echo "Linking in " $(pwd) 
#             cd $category
#                ln -s prod_250516_fixEC_v3 prod_250516_fixEC_v4
#           else 
#               echo "Skipping already existing " $process_dir
#           fi
#         fi
#   done 
# done
# # Ztt
# for process_dir in /data_CMS/cms/cuisset/cmt/*PrePlot/bul_${YEAR}_ZttHbb_v12/*; do
#   for category in cat_ZttHbb_OC90_boosted_bb_boostedTau cat_ZttHbb_OC90_boosted_bb_HPSTau cat_ZttHbb_OC90_resolved_1b_HPSTau cat_ZttHbb_OC90_resolved_2b_HPSTau; do
#         cd $process_dir
#         if [ -d $category ]; then
#           if [ ! -d $category/prod_250516_fixEC_v4 ]; then
#             echo "Linking in " $(pwd) 
#             cd $category
#                ln -s prod_250516_fixEC_v3 prod_250516_fixEC_v4
#           else 
#               echo "Skipping already existing " $process_dir
#           fi
#         fi
#   done 
# done

# removes only symlinks (no rm -r)
for process_dir in /data_CMS/cms/cuisset/cmt/*PrePlot/bul_${YEAR}_Z*H*_v12/*; do
  for category in cat_ZbbHtt_OC90_boosted_bb_boostedTau cat_ZbbHtt_OC90_boosted_bb_HPSTau cat_ZbbHtt_OC90_resolved_1b_HPSTau cat_ZbbHtt_OC90_resolved_2b_HPSTau cat_ZttHbb_OC90_boosted_bb_boostedTau cat_ZttHbb_OC90_boosted_bb_HPSTau cat_ZttHbb_OC90_resolved_1b_HPSTau cat_ZttHbb_OC90_resolved_2b_HPSTau; do
        cd $process_dir
        if [ -d $category ]; then
          if [  -h $category/prod_250516_fixEC_v4 ]; then
               rm $category/prod_250516_fixEC_v4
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
law run FeatureHistogramWrapper --version prod_250516_fixEC_dnnRes_v13 --MergePrePlot-version prod_250516_fixEC_v4 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_500bv,mass_cards  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --workers 5

law run FeatureHistogramWrapper --version prod_250516_fixEC_dnnRes_v13 --MergePrePlot-version prod_250516_fixEC_v4 --PrePlot-no-run  --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_500bv,mass_cards  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --workers 3
law run FeatureHistogramWrapper --version prod_250516_fixEC_dnnRes_v13 --MergePrePlot-version prod_250516_fixEC_v4 --PrePlot-no-run  --config-name bul_${YEAR}_ZttHbb_v12 \
 --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault,badWjets --FeatureHistogram-feature-tags dnn_res_500bv,mass_cards  --FeatureHistogram-process-group-name datacard_res_auto \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --workers 3


################## datacards DNN
law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio --CreateDatacards-float-bkg-norm-boosted 2016 --version prod_250516_fixEC_dnnRes_v9_cards_v36_smooth_floatBoosted --version-template prod_250516_fixEC_dnnRes_v9_cards_v36_smooth_floatBoosted/M__MASS__ --FeatureHistogramRebin-version prod_250516_fixEC_dnnRes_v13 --FeatureHistogram-version prod_250516_fixEC_dnnRes_v13 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000 \
  --feature-names-template dnn_ZZbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-hide-data False --workers 10 \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_res_auto  --FeatureHistogramRebin-from-merge-preplot \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-log-y --FeaturePlot-equal-bin-width --FeaturePlot-save-png --workers 10


# ZbbHtt
law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio --CreateDatacards-float-bkg-norm-boosted 2016 --version prod_250516_fixEC_dnnRes_v9_cards_v36_smooth_floatBoosted --version-template prod_250516_fixEC_dnnRes_v9_cards_v36_smooth_floatBoosted/M__MASS__ --FeatureHistogramRebin-version prod_250516_fixEC_dnnRes_v13 --FeatureHistogram-version prod_250516_fixEC_dnnRes_v13 --config-name bul_${YEAR}_ZbbHtt_v12  \
 --resonant-masses 500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000 \
  --feature-names-template dnn_ZHbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --dataset-names-after-skip-template ZprimeToZH_ZToBB_HToTauTau_M__MASS__,ZprimeToZH_ZToTauTau_HToBB_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-hide-data False  --workers 5 \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_res_auto \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False --FeatureHistogramRebin-hide-data False --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --workers 5
# ZttHbb
law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio --version prod_250516_fixEC_dnnRes_v9_cards_v22_smooth --version-template prod_250516_fixEC_dnnRes_v9_cards_v22_smooth/M__MASS__ --FeatureHistogramRebin-version prod_250516_fixEC_dnnRes_v9 --FeatureHistogram-version prod_250516_fixEC_dnnRes_v9  --config-name bul_${YEAR}_ZttHbb_v12  \
 --resonant-masses 500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000 \
  --feature-names-template dnn_ZHbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --dataset-names-after-skip-template ZprimeToZH_ZToTauTau_HToBB_M__MASS__,ZprimeToZH_ZToBB_HToTauTau_M__MASS__ --merge-bins-signal-template Zprime_Zh_Ztautauhbb_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_res_auto  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-hide-data False --workers 5 \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_res_auto \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False --FeatureHistogramRebin-hide-data False --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --workers 5


##### datacards ZZ_mass
# ZZ resolved
law run CreateDatacardsResonantWrapper --version prod_250516_fixEC_dnnRes_v3_cards_v3 --version-template prod_250516_fixEC_dnnRes_v3_cards_v3/M__MASS__ --FeatureHistogramRebin-version prod_250516_fixEC_dnnRes_v3 --FeatureHistogram-version prod_250516_fixEC_dnnRes_v1 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000 \
  --feature-names-template ZZKinFit_mass_res_forCards --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags mass_cards \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_zz_res_reduced  --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins  --FeatureHistogramRebin-rebin-mode template --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-hide-data False  \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz_res_reduced  --FeatureHistogramRebin-from-merge-preplot \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-log-y --FeaturePlot-equal-bin-width False --FeaturePlot-save-png --workers 5
# ZZ boosted
law run CreateDatacardsResonantWrapper --version prod_250516_fixEC_dnnRes_v3_cards_v3 --version-template prod_250516_fixEC_dnnRes_v3_cards_v3/M__MASS__ --FeatureHistogramRebin-version prod_250516_fixEC_dnnRes_v3 --FeatureHistogram-version prod_250516_fixEC_dnnRes_v1 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000 \
  --feature-names-template ZZ_svfit_mass_res_forCards --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags mass_cards \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_zz_res_reduced  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --FeatureHistogramRebin-rebin-mode template --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-hide-data False  \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz_res_reduced  --FeatureHistogramRebin-from-merge-preplot \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals  --FeaturePlot-log-y --FeaturePlot-equal-bin-width False --FeaturePlot-save-png --workers 10




################## testing
# prod_250516_fixEC_dnnRes_v5_cards_v5_testlnN7  prod_250516_fixEC_dnnRes_v5_cards_v5_testlnN6_nolnN
# ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau
--CreateDatacards-smooth-templates ratio _nolnN
law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True --CreateDatacards-smooth-templates ratio  --version prod_250516_fixEC_dnnRes_v5_cards_v5_testlnN8_newSmooth8 --version-template prod_250516_fixEC_dnnRes_v5_cards_v5_testlnN8_newSmooth8/M__MASS__ --FeatureHistogramRebin-version prod_250516_fixEC_dnnRes_v5 --FeatureHistogram-version prod_250516_fixEC_dnnRes_v5 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000 \
  --feature-names-template dnn_ZZbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_zz_res_reduced  --category-names ZZ_EC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-hide-data False  \
 --make-plots False --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz_res_reduced  --FeatureHistogramRebin-from-merge-preplot \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-log-y --FeaturePlot-equal-bin-width --FeaturePlot-save-png --workers 10


law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True --CreateDatacards-smooth-templates ratio  --version prod_250516_fixEC_dnnRes_v5_cards_v5_testlnN8_newSmooth3 --version-template prod_250516_fixEC_dnnRes_v5_cards_v5_testlnN8_newSmooth3/M__MASS__ --FeatureHistogramRebin-version prod_250516_fixEC_dnnRes_v5 --FeatureHistogram-version prod_250516_fixEC_dnnRes_v5 --config-name bul_2018_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000 \
  --feature-names-template dnn_ZZbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_zz_res_reduced  --category-names ZZ_EC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-hide-data False 


############################################################################################################################################################
############################################################################## NON-RESONANT #######################################
############################################################################################################################################################
# law run FeatureHistogramWrapper --version prod_250516_fixEC_dnnNonRes_v6 --MergePrePlot-version prod_250516_fixEC_v3 --PrePlot-no-run --config-name bul_${YEAR}_ZZ_v12 \
#  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
#  --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-feature-tags dnn_nonres --FeatureHistogram-process-group-name datacard_zz \
#   --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --MergePrePlot-store-systematics True --FeatureHistogram-store-systematics True  --workers 10

# prod_250516_fixEC_dnnNonRes_v9 has fixed normalization of some bkgs with Higgs
# prod_250516_fixEC_dnnNonRes_v18-19 (and possibly some before) have bugged smoothing/lnN
law run CreateDatacardsWrapper --CreateDatacards-replace-shape-lnN True   --CreateDatacards-smooth-templates ratio --CreateDatacards-float-bkg-norm-boosted 2016 --version prod_250516_fixEC_dnnNonRes_v30_smooth_floatBoosted --FeaturePlot-version prod_250516_fixEC_dnnNonRes_v13 --FeatureHistogramRebin-version prod_250516_fixEC_dnnNonRes_v13 --FeatureHistogram-version prod_250516_fixEC_dnnNonRes_v13 --MergePrePlot-version prod_250516_fixEC_v4  --config-name bul_${YEAR}_ZZ_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_auto  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogramRebin-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZZbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name datacard_auto \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10


## testing
law run CreateDatacardsWrapper --CreateDatacards-replace-shape-lnN False   --CreateDatacards-smooth-templates none --version prod_250516_fixEC_dnnNonRes_v24_nosmooth --FeaturePlot-version prod_250516_fixEC_dnnNonRes_v11 --FeatureHistogramRebin-version prod_250516_fixEC_dnnNonRes_v11 --FeatureHistogram-version prod_250516_fixEC_dnnNonRes_v11 --MergePrePlot-version prod_250516_fixEC_v4  --config-name bul_${YEAR}_ZZ_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_auto  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogramRebin-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZZbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_auto \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10



smooth-templates
# datacard datacard_reduced
PG_NAME=datacard_auto
law run CreateDatacardsWrapper  --CreateDatacards-replace-shape-lnN True --CreateDatacards-smooth-templates ratio --version prod_250516_fixEC_dnnNonRes_v30_smooth --FeaturePlot-version prod_250516_fixEC_dnnNonRes_v29 --FeatureHistogramRebin-version prod_250516_fixEC_dnnNonRes_v29 --FeatureHistogram-version prod_250516_fixEC_dnnNonRes_v26 --MergePrePlot-version prod_250516_fixEC_v4 --config-name bul_${YEAR}_ZbbHtt_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --CreateDatacards-feature-names dnn_ZHbbtt_500bv \
 --CreateDatacards-process-group-name $PG_NAME  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogramRebin-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot --FeatureHistogramRebin-merge-bins-signal zh_zbb_htt_signal --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZHbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name $PG_NAME \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10
PG_NAME=datacard_auto
law run CreateDatacardsWrapper --CreateDatacards-replace-shape-lnN True  --CreateDatacards-smooth-templates ratio --version prod_250516_fixEC_dnnNonRes_v30_smooth --FeaturePlot-version prod_250516_fixEC_dnnNonRes_v29 --FeatureHistogramRebin-version prod_250516_fixEC_dnnNonRes_v29 --FeatureHistogram-version prod_250516_fixEC_dnnNonRes_v26 --MergePrePlot-version prod_250516_fixEC_v4 --config-name bul_${YEAR}_ZttHbb_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --CreateDatacards-feature-names dnn_ZHbbtt_500bv \
 --CreateDatacards-process-group-name $PG_NAME  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogramRebin-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot --CreateDatacards-merge-bins-signal zh_ztt_hbb_signal --FeatureHistogramRebin-merge-bins-signal zh_ztt_hbb_signal --FeaturePlot-merge-bins-signal zh_ztt_hbb_signal --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZHbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault,badWjets --FeaturePlot-process-group-name $PG_NAME \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10







## testing bugged 2016
# mutau_os_iso
# --PrePlot-weights-to-skip bTagweightReshape,bTagweightReshapeExtrapFactor,pdfWeight,scaleWeight
# prod_250516_fixEC_v4_test1 : all weights
# prod_250516_fixEC_v4_test2 : skip bTagweightReshape,bTagweightReshapeExtrapFactor,pdfWeight,scaleWeight
# 
law run MergePrePlotWrapper --version prod_250516_fixEC_v4_test/5  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_2016_ZZ_v12 \
 --dataset-names tt_sl \
  --category-names ZZ_EC90_resolved_2b_HPSTau  \
  --region-names etau_os_iso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True  \
   --workers 8

law run MergePrePlotWrapper --version prod_250516_fixEC_v4_test3  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_2016_ZZ_v12 \
 --dataset-names tt_sl \
  --category-names ZZ_EC90_resolved_2b_HPSTau  \
  --region-names etau_os_iso \
  --PrePlot-feature-names ZZ_svfit_mass_res_forCards,LHE_HT,nJet --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True  \
   --workers 8 --PrePlot-weights-to-skip bTagweightReshape
