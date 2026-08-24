# from baseline
Ztt_svfit_mass_ellipse_Zbb_mass_ellipse__pg_zz_sig_vs_bkg__nodata
law run FeaturePlot2D 

# skimmed categorization
law run CategorizationWrapper --version prod_250315_ellipticalCut  --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250315 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_elliptical_cut --Categorization-keep-and-drop-file keep_and_drop_file_elliptical_cut \
  --category-names baseline_ultraskim --skip-dataset-tags nonDefault,data,resSignal,resOnly \
  --Categorization-workflow htcondor --Categorization-htcondor-scheduler llrt3condor.in2p3.fr --Categorization-poll-interval 5 --Categorization-retries 0 --Categorization-tasks-per-job 5 --Categorization-parallel-jobs 20 \
 --Categorization-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=1G' --workers 15 
 

law run FeaturePlot2D --version prod_250315_ellipse/test1 --PreprocessRDF-version prod_250315 --MergeCategorizationStats-version prod_241024 --PrePlot2D-skip-categorization --config-name bul_${YEAR}_ZZ_v12 \
 --category-name base_selection --region-name AAA --store-systematics False --plot-systematics False --do-qcd False \
 --skip-dataset-tags nonDefault,resSignal,resOnly,data --process-group-name zz_sig_vs_bkg --save-png  \
 --feature-names Ztt_svfit_mass_ellipse:Zbb_mass_ellipse  --workers 30 



###### version 2
law run CategorizationWrapper --version prod_250516_ellipticalCut  --config-name bul_${YEAR}_ZZ_v12 \
 --PreprocessRDF-version prod_250516 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_elliptical_cut --Categorization-keep-and-drop-file keep_and_drop_file_elliptical_cut \
  --category-names baseline_ultraskim --skip-dataset-tags nonDefault,data,resSignal,resOnly \
  --Categorization-workflow htcondor --Categorization-htcondor-scheduler llrt3condor.in2p3.fr --Categorization-poll-interval 5 --Categorization-retries 0 --Categorization-tasks-per-job 5 --Categorization-parallel-jobs 20 \
 --Categorization-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=1G,priority=-100' --workers 15 

law run CategorizationWrapper --version prod_250516_ellipticalCut  --config-name bul_${YEAR}_ZbbHtt_v12 \
 --PreprocessRDF-version prod_250516 --PreprocessRDF-category-name base_selection --PreprocessRDF-no-run  \
 --Categorization-feature-modules-file modulesrdf_cat_elliptical_cut --Categorization-keep-and-drop-file keep_and_drop_file_elliptical_cut \
  --category-names baseline_ultraskim --dataset-tags zh --skip-dataset-tags nonDefault,data,resSignal,resOnly \
  --Categorization-workflow htcondor --Categorization-htcondor-scheduler llrt3condor.in2p3.fr --Categorization-poll-interval 5 --Categorization-retries 0 --Categorization-tasks-per-job 5 --Categorization-parallel-jobs 20 \
 --Categorization-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=long,WNTag=el9,request_memory=1G,priority=-100' --workers 15 