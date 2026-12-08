# using config from ToRun/XToYY/commands_XToYY_1.sh
# NOTE (2026-10-22): the original ggZZ outputs below are empty because the
# LHE-only bbtautau filter rejected Pythia Z decays. Use the corrected study
# production documented at the end; do not reuse prod_260830c for ggZZ.

YEAR=2018
law run PreprocessRDFWrapper --version prod_260830c --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names ggZZ,ggZH_HToBB_ZToLL --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central \
 --workers 15


law run MergeCategorizationWrapper --version prod_260830c_option1 --PreprocessRDF-version prod_260830c  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names  ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central \
  --dataset-names ggZZ,ggZH_HToBB_ZToLL   \
  --workers 10


# need to split resolved/boostedtau : reatrained DNN boostedTau only exists for boostedTau....
law run MergePrePlotWrapper --version prod_260830c_option1  --MergeCategorization-version prod_260830c_option1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names ggZZ,ggZH_HToBB_ZToLL  \
  --category-names ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_500bv --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 20
law run MergePrePlotWrapper --version prod_260830c_option1  --MergeCategorization-version prod_260830c_option1 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names ggZZ,ggZH_HToBB_ZToLL  \
  --category-names ZZ_EC90_boosted_bb_boostedTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-tags dnn_res_retrained --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics True --workers 20


# Corrected ggZZ study, 2026-10-22. Requires the Pythia-Z decay support in
# Tools/Tools/python/gen_information.py. No existing production is overwritten.
# Z decays are already restricted to one bb and one tautau by the production
# fragment; sum_genw must include all 8300 generated NanoAOD events.
STUDY_VERSION=test_ggZZ_pythia_261022
law run PreprocessRDFWrapper --version "$STUDY_VERSION" --category-name base_selection --config-name bul_2018_ZZ_v12 \
 --dataset-names ggZZ --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central --workers 3

law run MergeCategorizationWrapper --version "$STUDY_VERSION" --PreprocessRDF-version "$STUDY_VERSION" \
 --config-name bul_2018_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central --dataset-names ggZZ --workers 3

law run MergePrePlotWrapper --version "$STUDY_VERSION" --MergeCategorization-version "$STUDY_VERSION" \
 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_2018_ZZ_v12 \
 --dataset-names ggZZ --category-names ZZ_EC90_resolved_1b_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_boosted_bb_HPSTau \
 --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --PrePlot-feature-tags dnn_res_500bv,dnn_nonres \
 --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics False --workers 3
law run MergePrePlotWrapper --version "$STUDY_VERSION" --MergeCategorization-version "$STUDY_VERSION" \
 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_2018_ZZ_v12 \
 --dataset-names ggZZ --category-names ZZ_EC90_boosted_bb_boostedTau \
 --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --PrePlot-feature-tags dnn_res_retrained_100b,dnn_res_500bv,dnn_nonres \
 --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics False --workers 2

# Additional ggZH original-model histograms for comparison with older qqZH
# boostedTau inputs. The retrained ZZ PNNs already exist in prod_260830c_option1.
law run MergePrePlotWrapper --version test_ggZH_originalPNN_261022 --MergeCategorization-version prod_260830c_option1 \
 --MergeCategorization-from-DNN-inference True --Categorization-no-run --PreprocessRDF-no-run --config-name bul_2018_ZZ_v12 \
 --dataset-names ggZH_HToBB_ZToLL --category-names ZZ_EC90_boosted_bb_boostedTau \
 --region-names etau_os_iso,mutau_os_iso,tautau_os_iso --PrePlot-feature-tags dnn_nonres,dnn_res_500bv \
 --PrePlot-preplot-modules-file preplot --PrePlot-store-systematics False --workers 2

# Normalize central histograms and make the comparisons (including existing
# ZH-analysis PrePlots). Generated artifacts go under cmt/studies, not git.
MPLCONFIGDIR=/tmp/gluon_mpl env -u PYTHONPATH studies/.pixi/envs/default/bin/python studies/gluon_fusion_impact.py


