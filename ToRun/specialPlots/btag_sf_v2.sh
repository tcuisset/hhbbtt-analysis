# Computing the btag reshaping weight extrapolation factors
# b-tag reshaping weights should not change the event yield. Thus correction factors are applied.
# these are binned per process (major backgrounds + individual signals), HT & nJets 
# Procedure
# - use baseline_resolved_nobtag special category without any btag requirement (boosted is included because it is nested in res2b, there is no way to veto it without applying btag selection)
# - make ultra-skimmed Categorization with special keep&drop and modules 
# - Run PrePlot2D twice, once with and once without btag weight
# - (for bkgs) run FeaturePlot2D twice with appropriate process group name grouping the main backgrounds together 
# - use notebook to make the ratio with/without btag weight
# - make correctionlib
# - apply factors at preplot
# - make plots with the factor using PrePlot to check agreement

# Systematics : the btag reshaping weights depend on the JEC variations. For 2016 the difference between nominal and JEC-varied is significant (a few %), larger than some JEC effects leading to one-sided variations
# To run with systematics, need to hack a bit (in order to force the framework to consider systematics even though the category and variables don't need systs directly, and )
# enable the force_systs_btag_study hardcoded flag in plotting.py (beginning of file)

############################################# cateorization
# making ultra skimmed samples for fast PrePlot
# this is very I/O intensive, do not run too many jobs at the same time !

# --systematic-names central,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11
# for systs : we add jer for technical reasons, not really needed
law run MergeCategorizationWrapper --version prod_250315  --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_btag_sf --Categorization-keep-and-drop-file keep_and_drop_file_btag_sf \
  --category-names baseline_resolved_nobtag  --workers 3 \
   --skip-dataset-tags nonDefault,data  --systematic-names central,jer,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11
#    --Categorization-workflow htcondor --Categorization-htcondor-scheduler llrt3condor.in2p3.fr --Categorization-poll-interval 5 --Categorization-retries 0 --Categorization-tasks-per-job 30 --Categorization-parallel-jobs 20 \
#  --Categorization-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,request_memory=1G,+SingularityCmd = "/grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/framework/el7_container"' --workers 30

# ZH
law run MergeCategorizationWrapper --version prod_250315  --config-name bul_${YEAR}_ZbbHtt_v12 \
 --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_btag_sf --Categorization-keep-and-drop-file keep_and_drop_file_btag_sf \
  --category-names baseline_resolved_nobtag --dataset-tags zh --workers 20 \
  --skip-dataset-tags nonDefault,data  --systematic-names central,jer,jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11


#######################################################################################################################################
###################################################### 2D extrap factors computation ######################################################
#######################################################################################################################################
# pg zz_full zz_sig_vs_bkg zz #  --PrePlot2D-version prod_250315_btag_extrap_factor_2D 
# backgrounds (same for ZZ & ZH, can just run ZZ)
law run FeaturePlot2D  --MergeCategorization-version prod_250315 --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZZ_v12 \
 --category-name baseline_resolved_nobtag --region-name baseline_region --store-systematics True --plot-systematics True --do-qcd False \
 --skip-dataset-tags nonDefault,signal,data --process-group-name zz --save-png  \
 --feature-names nJet:LHE_HT_variableBinning  --stack --log-z --workers 30 \
  --version prod_250315_btag_extrap_factor_2D_nobTagWeight_systs --PrePlot2D-weights-to-skip bTagweightReshape,bTagweightReshapeExtrapFactor,hem_weight
 --version prod_250315_btag_extrap_factor_2D_withbTagWeight_systs --PrePlot2D-weights-to-skip bTagweightReshapeExtrapFactor,hem_weight

# signal ZZ
law run FeaturePlot2D  --PrePlot2D-version prod_250315_btag_extrap_factor_signal_2D_systs  --MergeCategorization-version prod_250315 --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZZ_v12 \
 --category-name baseline_resolved_nobtag --region-name baseline_region --store-systematics True --plot-systematics True --do-qcd False \
 --skip-dataset-tags nonDefault,data --dataset-tags signal,resSignal --process-group-name all_signals --save-png  \
 --feature-names nJet:LHE_HT_variableBinning  --stack --log-z --workers 30 \
  --version prod_250315_btag_extrap_factor_2D_signal_nobTagWeight_systs --PrePlot2D-weights-to-skip bTagweightReshape,bTagweightReshapeExtrapFactor,hem_weight
 --version prod_250315_btag_extrap_factor_2D_signal_withbTagWeight_systs --PrePlot2D-weights-to-skip bTagweightReshapeExtrapFactor,hem_weight
# signal ZH
law run FeaturePlot2D  --PrePlot2D-version prod_250315_btag_extrap_factor_signal_2D  --MergeCategorization-version prod_250315 --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-name baseline_resolved_nobtag --region-name baseline_region --store-systematics True --plot-systematics True --do-qcd False \
 --skip-dataset-tags nonDefault,data --dataset-tags zh --process-group-name all_signals --save-png  \
 --feature-names nJet:LHE_HT_variableBinning  --stack --log-z --workers 30 \
  --version prod_250315_btag_extrap_factor_2D_signal_nobTagWeight_systs --PrePlot2D-weights-to-skip bTagweightReshape,bTagweightReshapeExtrapFactor,hem_weight
 --version prod_250315_btag_extrap_factor_2D_signal_withbTagWeight_systs --PrePlot2D-weights-to-skip bTagweightReshapeExtrapFactor,hem_weight



## combination of everything
function makeFeatPlot2DBkg(){
  law run FeaturePlot2D  --MergeCategorization-version prod_250315 --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZZ_v12 \
 --category-name baseline_resolved_nobtag --region-name baseline_region --store-systematics True --plot-systematics True --do-qcd False \
 --skip-dataset-tags nonDefault,signal,data --process-group-name zz --save-png  \
 --feature-names nJet:LHE_HT_variableBinning  --stack --log-z --workers 30 "$@" 
}
makeFeatPlot2DBkg --version prod_250315_btag_extrap_factor_2D_nobTagWeight_systs --PrePlot2D-weights-to-skip bTagweightReshape,bTagweightReshapeExtrapFactor,hem_weight
makeFeatPlot2DBkg --version prod_250315_btag_extrap_factor_2D_withbTagWeight_systs --PrePlot2D-weights-to-skip bTagweightReshapeExtrapFactor,hem_weight

function makeFeatPlot2DZZSig(){
  law run FeaturePlot2D  --PrePlot2D-version prod_250315_btag_extrap_factor_signal_2D_systs  --MergeCategorization-version prod_250315 --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZZ_v12 \
 --category-name baseline_resolved_nobtag --region-name baseline_region --store-systematics True --plot-systematics True --do-qcd False \
 --skip-dataset-tags nonDefault,data --dataset-tags signal,resSignal --process-group-name all_signals --save-png  \
 --feature-names nJet:LHE_HT_variableBinning  --stack --log-z --workers 30 "$@" 
}
makeFeatPlot2DZZSig --version prod_250315_btag_extrap_factor_2D_signal_nobTagWeight_systs --PrePlot2D-weights-to-skip bTagweightReshape,bTagweightReshapeExtrapFactor,hem_weight
makeFeatPlot2DZZSig --version prod_250315_btag_extrap_factor_2D_signal_withbTagWeight_systs --PrePlot2D-weights-to-skip bTagweightReshapeExtrapFactor,hem_weight

function makeFeatPlot2DZHSig(){
  law run FeaturePlot2D  --PrePlot2D-version prod_250315_btag_extrap_factor_signal_2D_systs  --MergeCategorization-version prod_250315 --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-name baseline_resolved_nobtag --region-name baseline_region --store-systematics True --plot-systematics True --do-qcd False \
 --skip-dataset-tags nonDefault,data --dataset-tags zh --process-group-name all_signals --save-png  \
 --feature-names nJet:LHE_HT_variableBinning  --stack --log-z --workers 30 "$@" 
}
makeFeatPlot2DZHSig --version prod_250315_btag_extrap_factor_2D_signal_nobTagWeight_systs --PrePlot2D-weights-to-skip bTagweightReshape,bTagweightReshapeExtrapFactor,hem_weight
makeFeatPlot2DZHSig --version prod_250315_btag_extrap_factor_2D_signal_withbTagWeight_systs --PrePlot2D-weights-to-skip bTagweightReshapeExtrapFactor,hem_weight
#######################################################################################################################################
######################### checking application of SFs
#######################################################################################################################################

# --PrePlot-skip-merging does not work !!!
# the order of weights-to-skip matters ! 

# backgrounds use FeaturePlot to merge the different dy & wjets samples together
# signals can use PrePlot directly

# 1) baseline without any b-tag weight
law run PrePlotWrapper --version prod_250315_btag_0604_systs  --MergeCategorization-version prod_250315  --config-name bul_${YEAR}_ZZ_v12 \
  --category-name baseline_resolved_nobtag  --region-names baseline_region,etau,mutau,tautau   \
  --skip-dataset-tags nonDefault,data  --PrePlot-store-systematics True \
  --PrePlot-feature-names nJet,LHE_HT,LHE_HT_low,LHE_HT_high,jet_btag_count_total,jet_btagcand_count \
 --workers 30 --PrePlot-weights-to-skip bTagweightReshape,bTagweightReshapeExtrapFactor,hem_weight --PrePlot-force-systematics-eventChanging jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11

# 2) FeaturePlot without any btag weight
law run FeaturePlotWrapper  --PrePlot-version prod_250315_btag_0604_systs  --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZZ_v12 \
 --category-names baseline_resolved_nobtag --region-names baseline_region,etau,mutau,tautau --FeaturePlot-store-systematics True --FeaturePlot-plot-systematics True --FeatureHistogram-propagate-syst-qcd False \
 --FeaturePlot-feature-names nJet,LHE_HT,LHE_HT_low,LHE_HT_high,jet_btag_count_total,jet_btagcand_count  --FeaturePlot-skip-dataset-tags nonDefault,signal,data --FeaturePlot-process-group-name zz \
 --FeaturePlot-do-qcd False --FeaturePlot-save-png  --FeaturePlot-stack \
 --version prod_250315_btag_0604_nobTagWeight_systs --PrePlot-weights-to-skip bTagweightReshape,bTagweightReshapeExtrapFactor,hem_weight --FeaturePlot-force-systematics-eventChanging jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11 


# 3) with btag and extrap weights : to be rerun every time extrap factors are updated
law run PrePlotWrapper --version prod_250315_btag_0604_v7_systs  --MergeCategorization-version prod_250315  --config-name bul_${YEAR}_ZZ_v12 \
  --category-name baseline_resolved_nobtag  --region-names baseline_region,etau,mutau,tautau   \
  --skip-dataset-tags nonDefault,data  --PrePlot-store-systematics True --PrePlot-preplot-modules-file preplot_btag \
  --PrePlot-feature-names nJet,LHE_HT,LHE_HT_low,LHE_HT_high,jet_btag_count_total,jet_btagcand_count \
 --PrePlot-weights-to-skip hem_weight --PrePlot-force-systematics-eventChanging jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11 --workers 20


# 4) run FeaturePlot
law run FeaturePlotWrapper  --PrePlot-version prod_250315_btag_extrap_factor_noSysts  --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZZ_v12 \
 --category-names baseline_resolved_nobtag --region-names baseline_region,etau,mutau,tautau --FeaturePlot-store-systematics True --FeaturePlot-plot-systematics True --FeatureHistogram-propagate-syst-qcd False \
 --FeaturePlot-feature-names nJet,LHE_HT,LHE_HT_low,LHE_HT_high,jet_btag_count_total,jet_btagcand_count  --FeaturePlot-skip-dataset-tags nonDefault,signal,data --FeaturePlot-process-group-name zz \
 --FeaturePlot-do-qcd False --FeaturePlot-save-png  --FeaturePlot-stack \
 --version prod_250315_btag_0604_withbTagWeight_v7_systs --PrePlot-version prod_250315_btag_0604_v7_systs --PrePlot-weights-to-skip hem_weight --FeaturePlot-force-systematics-eventChanging jec_1,jec_2,jec_3,jec_4,jec_5,jec_6,jec_7,jec_8,jec_9,jec_10,jec_11 

# 5) use notebook to plot ratio before/after

