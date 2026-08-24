#!/bin/bash

cd /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/framework9
# CONDOR_JOB_ID
exec > ToRun/testing/logs/condor-$T3_MACHINE-$(cat /dev/urandom | tr -cd 'a-f0-9' | head -c 5).txt                                                                      
exec 2>&1

source setup.sh
cd $_CONDOR_SCRATCH_DIR

echo $_CONDOR_SLOT
echo $(hostname)
echo  Running command with args "$@"

law run PreprocessRDF --version prod_250315_test_hhbtag/llrt3_$T3_MACHINE --category-name base_selection --config-name bul_2018_ZZ_v12 \
 --dataset-name tt_sl --branch 13 \
 --PreprocessRDF-modules-file modulesrdf \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_preproc_light "$@"



