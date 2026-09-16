



YEAR=2018
law run PreprocessRDFWrapper --version prod_260830c --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags XToYY --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central \
 --workers 5

law run MergeCategorizationWrapper --version prod_260830c --PreprocessRDF-version prod_260830b  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run False \
 --category-names base  \
 --Categorization-feature-modules-file modulesrdf_cat_light_XToYY --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference False --systematic-names central \
 --dataset-tags XToYY  \
  --workers 10 
