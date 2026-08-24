



############## fixing boosted elliptical cut
law run CategorizationDNNBatchWrapper --version prod_250516_fixEC --skip-dataset-tags nonDefault --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250516 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-5,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G' --CategorizationDNNBatchRunner-poll-interval 5 --CategorizationDNNBatchRunner-parallel-jobs 30 --workers 20
law run MergeCategorizationWrapper --version prod_250516_fixEC --PreprocessRDF-version prod_250516  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
 --skip-dataset-tags nonDefault \
  --workers 10

law run CategorizationDNNBatchWrapper --version prod_250516_fixEC --skip-dataset-tags nonDefault --config-name bul_${YEAR}_ZbbHtt_v12 \
 --PreprocessRDF-version prod_250516 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G,priority=-30' --CategorizationDNNBatchRunner-poll-interval 10 --CategorizationDNNBatchRunner-parallel-jobs 20 --workers 8 

law run CategorizationDNNBatchWrapper --version prod_250516_fixEC --skip-dataset-tags nonDefault --config-name bul_${YEAR}_ZttHbb_v12 \
 --PreprocessRDF-version prod_250516 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
  --CategorizationDNNBatchRunner-category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
   --CategorizationDNNBatchRunner-workflow htcondor --CategorizationDNNBatchRunner-htcondor-scheduler llrt3condor.in2p3.fr   --CategorizationDNNBatchRunner-retries 0 \
 --CategorizationDNNBatchRunner-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=3.5G,request_disk=2G,priority=-30' --CategorizationDNNBatchRunner-poll-interval 10 --CategorizationDNNBatchRunner-parallel-jobs 20 --workers 8

law run MergeCategorizationWrapper --version prod_250516_fixEC --PreprocessRDF-version prod_250516  --config-name bul_${YEAR}_ZbbHtt_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
 --skip-dataset-tags nonDefault \
  --workers 10
law run MergeCategorizationWrapper --version prod_250516_fixEC --PreprocessRDF-version prod_250516  --config-name bul_${YEAR}_ZttHbb_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11,jer,tes,met_unclustered,ele_scale,ele_resolution \
 --skip-dataset-tags nonDefault \
  --workers 10



###### linking resolved categories (they did not change)
# /grid_mnt/data__data.polcms/cms/cuisset/cmt/MergeCategorization/bul_2018_ZZ_v12/dy_ptz5/cat_ZZ_EC90_resolved_2b_HPSTau/prod_250516

for process_dir in /data_CMS/cms/cuisset/cmt/MergeCategorization/bul_${YEAR}_ZZ_v12/*; do
  for category in cat_ZZ_EC90_resolved_2b_HPSTau cat_ZZ_EC90_resolved_1b_HPSTau; do
        cd $process_dir
        if [ -d $category ]; then
          if [ ! -d $category/prod_250516_fixEC ]; then
            echo "Linking in " $(pwd) 
            cd $category
             ln -s prod_250516 prod_250516_fixEC
          else 
              echo "Skipping already existing " $process_dir
          fi
        fi
  done 
done

for process_dir in /data_CMS/cms/cuisset/cmt/MergeCategorization/bul_${YEAR}_ZbbHtt_v12/*; do
  for category in cat_ZbbHtt_OC90_resolved_2b_HPSTau cat_ZbbHtt_OC90_resolved_1b_HPSTau; do
        cd $process_dir
        if [ -d $category ]; then
          if [ ! -d $category/prod_250516_fixEC ]; then
            echo "Linking in " $(pwd) 
            cd $category
              ln -s prod_250516 prod_250516_fixEC
          else 
              echo "Skipping already existing " $process_dir
          fi
        fi
  done 
done
for process_dir in /data_CMS/cms/cuisset/cmt/MergeCategorization/bul_${YEAR}_ZttHbb_v12/*; do
  for category in cat_ZttHbb_OC90_resolved_2b_HPSTau cat_ZttHbb_OC90_resolved_1b_HPSTau; do
        cd $process_dir
        if [ -d $category ]; then
          if [ ! -d $category/prod_250516_fixEC ]; then
            echo "Linking in " $(pwd) 
            cd $category
              ln -s prod_250516 prod_250516_fixEC
          else 
              echo "Skipping already existing " $process_dir
          fi
        fi
  done 
done

################################################################################################################################################################################################################################################################################################################################################
################################################################################################################ PrePlot
################################################################################################################################################################################################################################
# versions: 
# -prod_250516_fixEC : fix to elliptical cut (categorization was rerun for boosted categories)
# - prod_250516_fixEC_v2 : first working preplot for fixEC
# - prod_250516_fixEC_v3 : clamp DNN values to [0, 1] to correct some problems in DNN values

law run MergePrePlotWrapper --version prod_250516_fixEC_v3  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault \
  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 40 --PrePlot-parallel-jobs 5
law run MergePrePlotWrapper --version prod_250516_fixEC_v2  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault \
  --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 3  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=-10' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 25 --PrePlot-parallel-jobs 5

law run MergePrePlotWrapper --version prod_250516_fixEC_v2  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZbbHtt_v12 \
 --skip-dataset-tags nonDefault \
  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=-20' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 5 \
  --workers 10 --PrePlot-parallel-jobs 5
law run MergePrePlotWrapper --version prod_250516_fixEC_v2  --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZttHbb_v12 \
 --skip-dataset-tags nonDefault \
  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags cards --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True  \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=-20' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 5 \
  --workers 10 --PrePlot-parallel-jobs 5

######################################################################################################## resonant
# Making resonant datacards : 
# 1) usual PrePlot with everything (can be shared with regular plotting)
# 2) FeatureHistogram with datacard_zz_res_reduced, incl. all resonant samples & all DNN masses (as for some reason '--FeatureHistogram-dataset-names-after-skip NO_STR' does not work as it should)
# 3) FeatureHistogramRebin, separately for each mass. 
# 4) CreateDatacards, separately for each mass

# from prod_250516_fixEC_dnnRes_v6 uses prod_250516_fixEC_v3 (v5 uses prod_250516_fixEC_v2)
law run FeatureHistogramWrapper --version prod_250516_fixEC_dnnRes_v6 --MergePrePlot-version prod_250516_fixEC_v3 --PrePlot-no-run  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault --FeatureHistogram-feature-tags dnn_res_500bv,mass_cards  --FeatureHistogram-process-group-name datacard_zz_res_reduced \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --workers 5

law run FeatureHistogramWrapper --version prod_250516_fixEC_dnnRes_v5 --MergePrePlot-version prod_250516_fixEC_v2 --PrePlot-no-run  --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault --FeatureHistogram-feature-tags dnn_res_500bv,mass_cards  --FeatureHistogram-process-group-name datacard_res_reduced \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --workers 2
law run FeatureHistogramWrapper --version prod_250516_fixEC_dnnRes_v5 --MergePrePlot-version prod_250516_fixEC_v2 --PrePlot-no-run  --config-name bul_${YEAR}_ZttHbb_v12 \
 --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault --FeatureHistogram-feature-tags dnn_res_500bv,mass_cards  --FeatureHistogram-process-group-name datacard_res_reduced \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --workers 2


################## datacards DNN
law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True   --CreateDatacards-smooth-templates ratio  --version prod_250516_fixEC_dnnRes_v6_cards_v6_smoothed --version-template prod_250516_fixEC_dnnRes_v6_cards_v6_smoothed/M__MASS__ --FeatureHistogramRebin-version prod_250516_fixEC_dnnRes_v6 --FeatureHistogram-version prod_250516_fixEC_dnnRes_v6 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000 \
  --feature-names-template dnn_ZZbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_zz_res_reduced  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-hide-data False  \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz_res_reduced  --FeatureHistogramRebin-from-merge-preplot \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-log-y --FeaturePlot-equal-bin-width --FeaturePlot-save-png --workers 10


# ZbbHtt
law run CreateDatacardsResonantWrapper --version prod_250516_fixEC_dnnRes_v5_cards_v4 --version-template prod_250516_fixEC_dnnRes_v5_cards_v4/M__MASS__ --FeatureHistogramRebin-version prod_250516_fixEC_dnnRes_v5 --FeatureHistogram-version prod_250516_fixEC_dnnRes_v5 --config-name bul_${YEAR}_ZbbHtt_v12  \
 --resonant-masses 500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000 \
  --feature-names-template dnn_ZHbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template ZprimeToZH_ZToBB_HToTauTau_M__MASS__,ZprimeToZH_ZToTauTau_HToBB_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly \
 --CreateDatacards-process-group-name datacard_res_reduced  --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --workers 5 \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_res_reduced \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False --FeatureHistogramRebin-hide-data False --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --workers 5
# ZttHbb
law run CreateDatacardsResonantWrapper --version prod_250516_fixEC_dnnRes_v5_cards_v4 --version-template prod_250516_fixEC_dnnRes_v5_cards_v4/M__MASS__ --FeatureHistogramRebin-version prod_250516_fixEC_dnnRes_v5 --FeatureHistogram-version prod_250516_fixEC_dnnRes_v5 --config-name bul_${YEAR}_ZttHbb_v12  \
 --resonant-masses 500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000 \
  --feature-names-template dnn_ZHbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template ZprimeToZH_ZToTauTau_HToBB_M__MASS__,ZprimeToZH_ZToBB_HToTauTau_M__MASS__ --merge-bins-signal-template Zprime_Zh_Ztautauhbb_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly \
 --CreateDatacards-process-group-name datacard_res_reduced  --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --workers 5 \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_res_reduced \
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

# preplot versions : prod_250516_dnnRes for 2017-16, prod_250516_dnnRes_v2 for 2018 ZZ
law run CreateDatacardsResonantWrapper --CreateDatacards-replace-shape-lnN True   --CreateDatacards-smooth-templates ratio  --version prod_250516_fixEC_dnnRes_v6_cards_v6_smoothed --version-template prod_250516_fixEC_dnnRes_v6_cards_v6_smoothed/M__MASS__ --FeatureHistogramRebin-version prod_250516_fixEC_dnnRes_v6 --FeatureHistogram-version prod_250516_fixEC_dnnRes_v6 --config-name bul_${YEAR}_ZZ_v12  \
 --resonant-masses 200,210,220,230,240,250,260,270,280,300,320,350,360,400,450,500,550,600,650,700,750,800,850,900,1000,1100,1200,1300,1400,1500,1600,1700,1800,1900,2000,2200,2400,2500,2600,2800,3000,3500,4000,4500,5000 \
  --feature-names-template dnn_ZZbbtt_500bv_M__MASS__ --FeatureHistogram-feature-names NO_STR --FeatureHistogram-feature-tags dnn_res_500bv \
  --CreateDatacards-skip-dataset-tags nonResOnly,resSignal,nonDefault --dataset-names-after-skip-template GluGluToXToZZTo2B2Tau_M__MASS__ --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-skip-dataset-tags nonResOnly,nonDefault \
 --CreateDatacards-process-group-name datacard_zz_res_reduced  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-drop-secondary-signals 20 --CreateDatacards-prune-shape-systs  --CreateDatacards-prune-bad-negligible-systs False --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-hide-data False  \
 --make-plots --FeaturePlot-skip-dataset-tags nonResOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz_res_reduced  --FeatureHistogramRebin-from-merge-preplot \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-log-y --FeaturePlot-equal-bin-width --FeaturePlot-save-png --workers 10



law run CreateDatacardsWrapper --CreateDatacards-replace-shape-lnN True   --CreateDatacards-smooth-templates ratio --version prod_250516_fixEC_dnnNonRes_v6_smooth --FeaturePlot-version prod_250516_fixEC_dnnNonRes_v6 --FeatureHistogramRebin-version prod_250516_fixEC_dnnNonRes_v6 --FeatureHistogram-version prod_250516_fixEC_dnnNonRes_v6 --MergePrePlot-version prod_250516_fixEC_v3  --config-name bul_${YEAR}_ZZ_v12  \
  --CreateDatacards-skip-dataset-tags resOnly,resSignal,nonDefault --FeatureHistogram-skip-dataset-tags resOnly,resSignal,nonDefault --CreateDatacards-feature-names dnn_ZZbbtt_500bv \
 --CreateDatacards-process-group-name datacard_zz  --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --CreateDatacards-merge-bins --CreateDatacards-prune-shape-systs --CreateDatacards-prune-bad-qcd-systs  --CreateDatacards-hide-data True --CreateDatacards-do-qcd --CreateDatacards-propagate-syst-qcd False --FeatureHistogramRebin-propagate-syst-qcd False  --CreateDatacards-store-systematics True  \
 --FeatureHistogramRebin-hide-data False --CreateDatacards-from-merge-preplot --FeatureHistogramRebin-from-merge-preplot --workers 5 \
 --make-plots --FeaturePlot-feature-names dnn_ZZbbtt_500bv --FeaturePlot-skip-dataset-tags resOnly,resSignal,nonDefault --FeaturePlot-process-group-name datacard_zz \
 --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y --FeaturePlot-plot-systematics True --workers 10

# datacard datacard_reduced
PG_NAME=datacard
law run CreateDatacardsWrapper --version prod_250516_fixEC_dnnNonRes_v6_smooth --FeaturePlot-version prod_250516_fixEC_dnnNonRes_v6 --FeatureHistogramRebin-version prod_250516_fixEC_dnnNonRes_v6 --FeatureHistogram-version prod_250516_fixEC_dnnNonRes_v6 --MergePrePlot-version prod_250516_fixEC_v3 --config-name bul_${YEAR}_ZbbHtt_v12  \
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
