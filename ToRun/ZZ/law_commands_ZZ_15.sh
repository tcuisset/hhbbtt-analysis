##
#### resolved categories
## MC mergecat
# prod_250516_fixEC symlink to prod_250516

## data mergecat
# prod_250516_kinfit_fixResolutionData is the one to use (others bugged kinfit)

## MC PrePlot
# prod_250516_kinfit_fixResolutionData_v5 --(link)->  prod_250516_fixEC_v4 --(bkg only link, signal updated)> prod_250516_fixEC_v3
# they all use MergeCat prod_250516_fixEC

#### boosted-HPS
## MC mergecat prod_250516_fixEC was rerun to fix EC (softdrop mass mbb)

#### boostedTau

cd /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/framework9 && source setup.sh
YEAR=2018




######## resolved linking mergecat
for YEAR in 2018 2017 2016 2016_HIPM; do
for process_dir in /data_CMS/cms/cuisset/cmt/MergeCategorization/bul_${YEAR}_ZZ_v12/*; do
  for category in cat_ZZ_EC90_resolved_2b_HPSTau cat_ZZ_EC90_resolved_1b_HPSTau; do
        cd $process_dir
        if [ -d $category ]; then
        #   rm $category/prod_250516_linkFix_Feb26
          if [ ! -d $category/prod_250516_linkFix_Feb26 ]; then
            if [[ $process_dir == *v12/data_* ]]; then
                echo "Linking (data) in " $(pwd) 
                cd $category
                ln -s prod_250516_kinfit_fixResolutionData prod_250516_linkFix_Feb26
            else 
                echo "Linking in " $(pwd) 
                cd $category
                ln -s prod_250516 prod_250516_linkFix_Feb26
            fi
          else 
              echo "Skipping already existing " $process_dir
          fi
        fi
  done 
done
done



 --dataset-tags hpsData,limited --skip-dataset-tags nonDefault 
law run MergePrePlotWrapper --version prod_250516_linkFix_Feb26_plotv2  --MergeCategorization-version prod_250516_linkFix_Feb26 --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault,badWjets,met \
  --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-names Zbb_pt,Zbb_pt_high,Zbb_mass,Zbb_mass_ellipse,Ztt_pt,Ztt_pt_high,Ztt_mass,Ztt_met_mass,Ztt_svfit_pt,Ztt_svfit_pt_high,Ztt_svfit_mass,Ztt_svfit_mass_ellipse,ZZ_pt,ZZ_pt_high,ZZ_mass,ZZ_svfit_pt,ZZ_svfit_mass,ZZ_svfit_mass_fine,ZZ_svfit_mass_res_veryHigh_varBin,ZZKinFit_mass,ZZKinFit_mass_res,ZZKinFit_mass_res_low,ZZKinFit_mass_res_high,ZZKinFit_chi2 \
   --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True --workers 20 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0,Rank=kflops' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 3 \
  --workers 20 --PrePlot-parallel-jobs 10

# we should not mix SM and resonant (makes a mess out of zz_bbtt process)
law run FeaturePlotWrapper --version prod_250516_linkFix_Feb26_plotv2_withResonant --MergePrePlot-version prod_250516_linkFix_Feb26_plotv2  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeaturePlot-skip-dataset-tags nonDefault,badWjets,met,nonResOnly --FeaturePlot-dataset-names-after-skip zz_sl_signal --FeaturePlot-process-group-name zz_full \
 --FeaturePlot-feature-names Zbb_pt,Zbb_pt_high,Zbb_mass,Zbb_mass_ellipse,Ztt_pt,Ztt_pt_high,Ztt_mass,Ztt_met_mass,Ztt_svfit_pt,Ztt_svfit_pt_high,Ztt_svfit_mass,Ztt_svfit_mass_ellipse,ZZ_pt,ZZ_pt_high,ZZ_mass,ZZ_svfit_pt,ZZ_svfit_mass,ZZ_svfit_mass_fine,ZZ_svfit_mass_res_veryHigh_varBin,ZZKinFit_mass,ZZKinFit_mass_res,ZZKinFit_mass_res_low,ZZKinFit_mass_res_high,ZZKinFit_chi2 \
 --FeatureHistogram-from-merge-preplot True  --FeaturePlot-hide-data False --FeaturePlot-do-qcd   --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-log-y False \
  --FeaturePlot-store-systematics True --FeaturePlot-plot-systematics True  --workers 6



## comparison m(tautau)
law run MergePrePlotWrapper --version prod_250516_linkFix_Feb26_plotv3  --MergeCategorization-version prod_250516_linkFix_Feb26 --Categorization-no-run --PreprocessRDF-no-run --config-name bul_${YEAR}_ZZ_v12 \
 --skip-dataset-tags nonDefault,badWjets,met \
  --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_os_iso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_os_iso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso \
  --PrePlot-feature-names Ztt_mass_forComparison,Ztt_svfit_mass_forComparison \
   --PrePlot-preplot-modules-file preplot_fix_met --PrePlot-store-systematics True --workers 20 \
  --PrePlot-workflow htcondor --PrePlot-htcondor-scheduler llrt3condor.in2p3.fr  --PrePlot-poll-interval 5  --PrePlot-retries 0 --PrePlot-avoid-vms False \
 --PrePlot-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,T3queue=short,WNTag=el9,priority=0,Rank=kflops' --PrePlotWrapper-auto-request-memory True --PrePlot-tasks-per-job 5 \
  --workers 30 --PrePlot-parallel-jobs 10
law run FeaturePlotWrapper --version prod_250516_linkFix_Feb26_plotv3_withResonant --MergePrePlot-version prod_250516_linkFix_Feb26_plotv3  --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau  \
  --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeaturePlot-skip-dataset-tags nonDefault,badWjets,met,nonResOnly --FeaturePlot-dataset-names-after-skip zz_sl_signal --FeaturePlot-process-group-name zz_full \
 --FeaturePlot-feature-names Ztt_mass_forComparison,Ztt_svfit_mass_forComparison \
 --FeatureHistogram-from-merge-preplot True  --FeaturePlot-hide-data False --FeaturePlot-do-qcd   --FeaturePlot-save-png  --FeaturePlot-stack --FeaturePlot-log-y False \
  --FeaturePlot-store-systematics True --FeaturePlot-plot-systematics True  --workers 6



######################## CONTROL REGION OUTSIDE EC