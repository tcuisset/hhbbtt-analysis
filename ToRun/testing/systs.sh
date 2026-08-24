

law run PreprocessRDFWrapper --version prod_250315_test/uncert2 --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names tt_sl --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file --systematic-names central,jec_6,jer,tes \
  --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 15 --split-syst-group 17 \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-10,T3queue=long,WNTag=el9,request_memory=5G,+SingularityCmd = "/grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/framework/el7_container"' \
  --PreprocessRDF-retries 0 --PreprocessRDF-parallel-jobs 150 --workers 40 --PreprocessRDF-tasks-per-job 1


law run PreprocessRDFWrapper --version prod_250315_test/uncert3 --category-name base_selection --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names dy --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --systematic-names central,jec_6,jer,tes \
  --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 15 --split-syst-group 17 \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-10,T3queue=long,WNTag=el9,request_memory=5G,+SingularityCmd = "/grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/framework/el7_container"' \
  --PreprocessRDF-retries 0 --PreprocessRDF-parallel-jobs 150 --workers 40 --PreprocessRDF-tasks-per-job 1



# skimmed categorization
law run CategorizationWrapper --version prod_250315_test/uncert3  --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --PreprocessRDF-version prod_250315  \
 --Categorization-feature-modules-file modulesrdf_cat_light  \
  --category-names base --dataset-names tth_tautau  --workers 25 --systematic-names central,jec_8,jec_9

law run MergeCategorizationWrapper --version prod_250315_test/uncert3  --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_light  \
  --category-names base --dataset-names dy  --workers 10 --systematic-names central,jec_6,jer,tes





## test on DNN0417
law run MergeCategorizationWrapper --version prod_250315_test/DNN0417 --JoinDNNInference-version prod_250315  --config-name bul_${YEAR}_ZZ_v12 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run --Categorization-no-run \
 --category-names ZZ_EC90_resolved_2b_HPSTau  \
 --Categorization-feature-modules-file modulesrdf_cat_light --Categorization-keep-and-drop-file keep_and_drop_file_light \
 --MergeCategorization-from-DNN-inference True --systematic-names central,jec_6,jer,tes \
 --dataset-names tt_sl \
  --workers 20