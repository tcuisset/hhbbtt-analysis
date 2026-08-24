# tag&probe on ttbar boosted


# Muon SF
# -effs ? https://gitlab.cern.ch/cms-muonPOG/MuonReferenceEfficiencies/blob/master/EfficienciesStudies/2018_trigger/theJSONfile_2018Data_AfterMuonHLTUpdate.json

# JME DPS on top/W tagging calibration https://cds.cern.ch/record/2929534/files/DP2025_010.pdf
# associated wiki https://twiki.cern.ch/twiki/bin/view/CMS/JetTopTagging#Useful_recipes
# skimmer JME https://github.com/cms-jet/boostedWScalefactorProducer/blob/2018/Skimmer/python/skimmer.py#L8
# JME slides https://indico.cern.ch/event/894842/contributions/3773612/attachments/2001245/3340742/Presentation.pdf
# https://indico.cern.ch/event/894842/#34-wtop-tagging-full-run-ii-dp

# prod_251027 : first version
# prod_251027_v2 : bugged
# prod_251027_v3 : remove deltaR(tag muon, tag AK4) requirement (replaced with iso || tight IP cuts) and ignore FatJet for lepton veto
# prod_251027_v4 : use mvaTTH (=promptMVA) for tag muons, and remove W pT reco cut, removed MET cut

law run PreprocessRDF --version prod_251027/test1 --category-name base_selection_ttbarTagProbe --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-name tt_sl --PreprocessRDF-modules-file modulesrdf_boostedTauTTbar \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_boosted_studies --branch 6 --compute-filter-efficiency
 
law run PreprocessRDF --version prod_251027/test2 --category-name base_selection_ttbarTagProbe --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-name data_mutau_a --PreprocessRDF-modules-file modulesrdf_boostedTauTTbar \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_boosted_studies --branch 0 --compute-filter-efficiency
 



law run PreprocessRDFWrapper --version prod_251027_v4 --category-name base_selection_ttbarTagProbe --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names data_mutau_a,data_mutau_b,data_mutau_c,data_mutau_d --PreprocessRDF-modules-file modulesrdf_boostedTauTTbar \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_boosted_studies --systematic-names central \
 --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 5  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-20,T3queue=long,WNTag=el9,request_memory=3G' \
  --PreprocessRDF-retries 0 --PreprocessRDF-parallel-jobs 15 --workers 5 --PreprocessRDF-tasks-per-job 1 --PreprocessRDF-ignore-submission
 

law run PreprocessRDFWrapper --version prod_251027_v4 --category-name base_selection_ttbarTagProbe --config-name bul_${YEAR}_ZZ_v12 \
 --dataset-names tt_dl,tt_sl,tt_fh,dy --PreprocessRDF-modules-file modulesrdf_boostedTauTTbar \
 --PreprocessRDF-keep-and-drop-file keep_and_drop_file_boosted_studies --systematic-names central \
 --PreprocessRDF-workflow htcondor --PreprocessRDF-htcondor-scheduler llrt3condor.in2p3.fr  --PreprocessRDF-poll-interval 5  \
 --PreprocessRDF-custom-condor-tag 'include : /opt/exp_soft/cms/t3/t3queue |,priority=-20,T3queue=long,WNTag=el9,request_memory=4G' \
  --PreprocessRDF-retries 0 --PreprocessRDF-parallel-jobs 20 --workers 5 --PreprocessRDF-tasks-per-job 5 --PreprocessRDF-ignore-submission