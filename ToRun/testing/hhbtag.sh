
# law run PreprocessRDFWrapper --version prod_240305 --category-names base_selection --config-name ul_2017_ZbbHtt_v12 \
#  --skip-dataset-tags secondary \
#  --PreprocessRDF-modules-file modulesrdf \
#  --PreprocessRDF-keep-and-drop-file keep_and_drop_file

CMT_STORE_EOS_PREPROCESSING=/scratch/cuisset/cmt/test_hhbtag
law run PreprocessRDF --version prod_240416_hhbtagv2 --category-name base_selection --config-name ul_2018_ZbbHtt_v12 \
 --dataset-name tt_sl \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file --PreprocessRDF-modules-file modulesrdf_HHbtag_v2_only --workers 20 --print-status 1




law run PreprocessRDF --version prod_250315_test_hhbtag --category-name base_selection --config-name bul_2018_ZZ_v12 \
 --dataset-name ggf_sm \
 --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light --workers 5 --print-status 1





requirements = (Machine == "llrgrwn011.in2p3.fr")

condor_submit T3Machine=011 submit_condor.sub 
law run PreprocessRDF --version prod_250315_test_hhbtag/llrt3_$machine --category-name base_selection --config-name bul_2018_ZZ_v12 \
 --dataset-name tt_sl --branch 0 \
 --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light 
 
llrgrwnvm001.in2p3.fr x64/AlmaLinux9    0     8    0    15.36      8    15.36    0.00 Ui     0.05 *        
llrgrwnvm002.in2p3.fr x64/AlmaLinux9    0     8    0    15.36      8    15.36    0.00 Ui     0.00 *        
llrgrwnvm003.in2p3.fr x64/AlmaLinux9    0     8    0    15.36      8    15.36    0.00 Ui     0.05 *        
llrgrwnvm004.in2p3.fr x64/AlmaLinux9    0     8    0    15.36      8    15.36    0.00 Ui     0.05 *        
llrgrwnvm005.in2p3.fr x64/AlmaLinux9    0     8    0    15.36      8    15.36    0.00 Ui     0.00 *        
llrgrwnvm006.in2p3.fr x64/AlmaLinux9    0     8    0    15.36      8    15.36    0.00 Ui     0.30 *        
llrgrwnvm007.in2p3.fr x64/AlmaLinux9    0     8    0    15.36      8    15.36    0.01 Ui     0.00 *        
llrgrwnvm008.in2p3.fr x64

# still el7 : 019 061 062 063
# already run : 
for T3Machine in 009 010 011 012 021 025 026 028 031 035 039 041 048 049 054 055  067 068 069 070 072 073 074 076 077 078 079 086 087 088 089 090 vm001 vm002 vm003 vm004 vm005 vm006 vm007 vm008; do
condor_submit T3Machine=$T3Machine submit_condor.sub 
done