# Command recipe: run individual blocks from framework9 after sourcing setup.sh.
# Do not execute this whole file as a production script.
#
# Full current "cat" group: 45 features. Checked representative tt_sl ROOT files:
#   resolved prod_250516_kinfit_fixResolutionData_v5: DNN only;
#   resolved prod_250516_linkFix_Feb26_plotv2: only 22 of the 45 cat features;
#   boosted HPS prod_250516_v7: DNN only;
#   boosted tau prod_251029_systs_DNNretrained_v2: DNN only.
# Refill histograms from existing MergeCategorization, without rerunning ntuples.
# All commands write the same PrePlot version, so no new output symlinks are needed.
#
# Background input provenance (law_commands_ZZ_15.sh and ZZ_14_systs.sh):
#   resolved: prod_250516_linkFix_Feb26, already linked separately per dataset to
#     prod_250516 (MC) / prod_250516_kinfit_fixResolutionData (data).
#     preplot_fix_met repairs the old MET trigger SF, as in ZZ_15.
#   boosted HPS: prod_250516_fixEC (fixed softdrop mass elliptical cut).
#   boosted tau: prod_251029_systs_DNNretrained_v1 (limitedBoostedTau + met).
#     Use the current preplot modules for the updated ParticleNet SF treatment.
#
# IMPORTANT: store-systematics=True follows the current config. In the working
# tree at preparation time, base_config.py sets systematics_mode="no_systs";
# event-changing variations are therefore disabled even with this option True.
# Weight variations remain enabled. Choose the intended config before production.

source setup.sh
YEAR=2018
PLOT_VERSION=prod_260830c_catPlot
CATEGORIES=ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_boosted_bb_boostedTau
HPS_CATEGORIES=ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau
REGIONS=etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso
SIGNAL_REGIONS=etau_os_iso,mutau_os_iso,tautau_os_iso

# 1. New signals: the requested command, with the common variables above.
law run MergePrePlotWrapper --version ${PLOT_VERSION} \
 --MergeCategorization-version prod_260830c_option1 --MergeCategorization-from-DNN-inference True \
 --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags XToYY --category-names ${CATEGORIES} --region-names ${REGIONS} \
 --PrePlot-feature-tags cat --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 20

# 2. Backgrounds AND data, including all ABCD regions for QCD estimation.
# Exclude XToYY here: signals must read their own MergeCategorization production.
# Keep the historical category-specific dataset selections (no MET in HPS).
law run MergePrePlotWrapper --version ${PLOT_VERSION} \
 --MergeCategorization-version prod_250516_linkFix_Feb26 --MergeCategorization-from-DNN-inference True \
 --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault,badWjets,nonResOnly,resSignal,XToYY,met \
 --category-names ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau --region-names ${REGIONS} \
 --PrePlot-feature-tags cat --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True --workers 20 \
 --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 1 \
  --workers 40 --PrePlot-parallel-jobs 10

law run MergePrePlotWrapper --version ${PLOT_VERSION} \
 --MergeCategorization-version prod_250516_fixEC --MergeCategorization-from-DNN-inference True \
 --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault,badWjets,nonResOnly,resSignal,XToYY,met \
 --category-names ZZ_EC90_boosted_bb_HPSTau --region-names ${REGIONS} \
 --PrePlot-feature-tags cat --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 20 \
 --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 1 \
  --workers 40 --PrePlot-parallel-jobs 5

law run MergePrePlotWrapper --version ${PLOT_VERSION} \
 --MergeCategorization-version prod_251029_systs_DNNretrained_v1 --MergeCategorization-from-DNN-inference True \
 --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags limitedBoostedTau,met --skip-dataset-tags nonDefault,badWjets,nonResOnly,resSignal,XToYY \
 --category-names ZZ_EC90_boosted_bb_boostedTau --region-names ${REGIONS} \
 --PrePlot-feature-tags cat --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 20 \
 --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 2  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 1 \
  --workers 40 --PrePlot-parallel-jobs 5

# Append --print-status 1 to a command to inspect its outputs before running it.
# For a focused smoke run replace MergePrePlotWrapper by PrePlot, dataset-tags /
# skip-dataset-tags by --dataset-name tt_sl, category-names by --category-name
# <one category>, and append --branch 0 --workers 1.
# no-run guards prevent Categorization/Preprocess execution; existing merged
# inputs satisfy MergeCategorization without executing its upstream DNN tasks.

# 3. PNG/PDF plots with QCD and the XToYY signals. FeaturePlot passes its feature
# and dataset selections to FeatureHistogram; no pre-rebinning for these shapes.
# PrePlot-no-run prevents missing histograms from starting ntuple processing.
law run FeaturePlotWrapper --version ${PLOT_VERSION} --MergePrePlot-version ${PLOT_VERSION} \
 --PrePlot-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ${HPS_CATEGORIES} --region-names ${SIGNAL_REGIONS} \
 --FeaturePlot-skip-dataset-tags nonDefault,badWjets,nonResOnly,resSignal,met \
 --FeaturePlot-process-group-name datacard_res_auto --FeaturePlot-feature-tags cat \
 --FeatureHistogram-from-merge-preplot True --FeatureHistogram-pre-rebin False \
 --FeaturePlot-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeaturePlot-hide-data False \
 --FeaturePlot-store-systematics True --FeaturePlot-plot-systematics True \
 --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-save-png --FeaturePlot-log-y False --workers 6

law run FeaturePlotWrapper --version ${PLOT_VERSION} --MergePrePlot-version ${PLOT_VERSION} \
 --PrePlot-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau --region-names ${SIGNAL_REGIONS} \
 --FeaturePlot-dataset-tags limitedBoostedTau,met,XToYY \
 --FeaturePlot-skip-dataset-tags nonDefault,badWjets,nonResOnly,resSignal \
 --FeaturePlot-process-group-name datacard_res_auto --FeaturePlot-feature-tags cat \
 --FeatureHistogram-from-merge-preplot True --FeatureHistogram-pre-rebin False \
 --FeaturePlot-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeaturePlot-hide-data False \
 --FeaturePlot-store-systematics True --FeaturePlot-plot-systematics True \
 --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-save-png --FeaturePlot-log-y False --workers 6
