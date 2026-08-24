###################" Valgrind"
valgrind --tool=callgrind --instr-atstart=no law run PreprocessRDF --version prod_240725_test --category-name base_selection --config-name ul_2018_ZZ_v12 --dataset-name tt_dl --PreprocessRDF-modules-file modulesrdf_test --PreprocessRDF-keep-and-drop-file keep_and_drop_file --branch 33 --systematic jec --systematic-direction down


valgrind --tool=callgrind --instr-atstart=no law run Categorization --version prod_240430_callgrind --category-name ZbbHtt_elliptical_cut_90 --config-name ul_2018_ZbbHtt_v12 \
 --dataset-name tt_sl \
 --PreprocessRDF-version prod_240305 \
 --Categorization-base-category-name base_selection \
 --Categorization-feature-modules-file modulesrdf_ZHresonant_syst --workers 1 --branch 0


callgrind_control -i on



############## cProfile (Python)

python3 -m cProfile -o preplot.prof $(which law) run PrePlot --version prod_240725_test --MergeCategorization-version prod_240725  --config-name ul_2018_ZZ_v12 \
 --category-name ZZ_elliptical_cut_90_resolved_1b  --dataset-name tt_sl --feature-tags base,cat  \
  --branch 0