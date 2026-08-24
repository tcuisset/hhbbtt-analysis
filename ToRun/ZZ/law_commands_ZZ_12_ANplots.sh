# BoostedTaus 5th prod (fix e-tau trigger)
# prod_250314 : fix etau trigger
# prod_250315 : tight DeepTauVsEle in etau channel + bjet eta cut fix for 2016
cd /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/framework9 && source setup.sh
YEAR=2018



############################### plot
#  --years 2018
law run RunPlots --version prod_250315_ANv3 --mode plot --FeatureHistogram-version prod_250315 --PrePlot-version prod_250315 --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --do-ZZ True --do-ZbbHtt True --do-ZttHbb True --workers 10 --year 2018
python3 CopyPlots_DNN.py --prod prod_250315_ANv3  --DNN  --year 2018 
python3 CopyPlots_DNN.py --prod prod_250315_ANv3  --DNN --proc ZbbHtt --year 2018 
python3 CopyPlots_DNN.py --prod prod_250315_ANv3  --DNN --proc ZttHbb --year 2018 


# QCD
law run RunPlots --version prod_250315 --mode plot  --FeaturePlot-version  prod_250315_QCD_CR --FeatureHistogram-version prod_250315 --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --do-ZZ True --do-ZbbHtt False --do-ZttHbb False --do-qcd-CR --years 2018


######" resonant" ## CHECK ANv version
--years 2018
# ZZ
law run RunPlotsRes --version prod_250315_ANv2 --mode plot --FeatureHistogram-version prod_250315 --PrePlot-version prod_250315 --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --FeatureHistogram-hide-data False --do-ZZ True --do-ZbbHtt False --do-ZttHbb False  --masses 200,500,1000,2000,3000,4000,5000 --workers 10
python3 CopyPlots_DNN.py  --prod prod_250315_ANv2 --res --masses 200,500,1000,2000,3000,4000,5000 --DNN --year 2018 
python3 CopyPlots_DNN.py   --prod prod_250315_ANv2 --res --masses 200,500,1000,2000,3000,4000,5000 --proc ZZ --var kinfit_auto --year 2018 

# ZH
law run RunPlotsRes --version prod_250315_ANv2 --mode plot --FeatureHistogram-version prod_250315 --PrePlot-version prod_250315 --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --do-ZZ False --do-ZbbHtt True --do-ZttHbb True  --masses 500,800,1000,1600,2500,4000,6000 --workers 10 --years 2018
python3 CopyPlots_DNN.py  --prod prod_250315_ANv2 --res --masses 500,800,1000,1600,2500,4000,6000 --DNN --proc ZbbHtt --year 2017,2016,2016_HIPM
python3 CopyPlots_DNN.py  --prod prod_250315_ANv3 --res --masses 500,800,1000,1600,2500,4000,6000 --DNN --proc ZttHbb --year 2018




law run FeaturePlot --version prod_250315_AN_test/test3 --FeatureHistogram-version prod_250315 --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --FeatureHistogram-hide-data False --config-name bul_2018_ZZ_v12 --category-name ZZ_EC90_boosted_bb_boostedTau --region-name etau_os_iso --skip-dataset-tags nonDefault,nonResOnly,resSignal, --dataset-names-after-skip GluGluToXToZZTo2B2Tau_M2000 --process-group-name zz_res --do-qcd --feature-names dnn_ZZbbtt_500bv_M2000 \
 --stack --normalize-signals --blinded --save-png --equal-bin-width --merge-bins --hide-data False