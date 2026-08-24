############ Making samples keeping all branches for event displays

law run PreprocessRDFWrapper --version prod_251022_boostedOnly --category-name base_selection_fatjet --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-tags met,limitedBoostedTau --PreprocessRDF-modules-file modulesrdf_preprocAndCat \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_all --systematic-names central \
 --dataset-names tt_dl

law run PreprocessRDF --version prod_251022_boostedOnly --category-name base_selection_fatjet --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-name tt_dl --PreprocessRDF-modules-file modulesrdf_preprocAndCat \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_all 
 


#   --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 5  \
#  --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-20,T3queue=short,WNTag=el9,request_memory=4G' \
#   --PreprocessRDF-retries 0 --PreprocessRDF-parallel-jobs 50 --workers 40 --PreprocessRDF-tasks-per-job 3 --PreprocessRDF-ignore-submission

