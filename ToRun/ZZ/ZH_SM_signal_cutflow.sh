# doing fuill cutflow on ZH signal SM, including ellpitical cut
# not using "base_selection" and running Categorization without elliptical cut


law run PreprocessRDFWrapper --version prod_250315 --category-name base --config-name bul_${YEAR}_ZbbHtt_v12 \
 --dataset-names zh_zbb_htt_signal,zh_ztt_hbb_signal --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central 


law run MergeCategorizationWrapper --version prod_250315_noDNN --PreprocessRDF-version prod_250315  --config-name bul_${YEAR}_ZbbHtt_v12 --PreprocessRDF-category-name base --PreprocessRDF-no-run \
 --category-names base  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference False --systematic-names central \
 --dataset-names zh_zbb_htt_signal,zh_ztt_hbb_signal \
  --workers 5

# efficiency of orthogonal cut (by itself) : 85% for ZbbHtt, 61% for ZttHbb


############################ resonant
law run MergeCategorizationWrapper --version prod_250516_noDNN --PreprocessRDF-version prod_250516  --config-name bul_${YEAR}_ZttHbb_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names base  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference False --systematic-names central \
 --dataset-tags nonResSignal,resSignal \
  --workers 10

