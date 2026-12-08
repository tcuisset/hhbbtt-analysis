from analysis_tools import ObjectCollection, Category, Process, Dataset, Feature, Systematic
from analysis_tools.utils import DotDict
from analysis_tools.utils import join_root_selection as jrs
from plotting_tools import Label
from collections import OrderedDict

from config.base_config_ZZ import Config as base_config_ZZ, res_mass_ZZ, XToYY_masses_pairs
from config.bul_2018_v12 import setupBtagDeeptau, get_common_datasets_v12 #,get_2018_v12_weights

class Config_bul_2018_ZZ_v12(base_config_ZZ):
    def __init__(self, *args, **kwargs):
        self.useBoostedTaus = True
        setupBtagDeeptau(self)
        super().__init__(*args, **kwargs)

        self.regions = self.add_regions()
        self.categories = self.add_categories()


    #@override
    def add_datasets(self):
        datasets = get_common_datasets_v12(self)

        # ZZ datasets
        # ZZ_SL is split in 2 processes :
        # - zz_sl_signal (with filter for bbtautau decay) 
        # - zz_sl_background (with inverted filter)
        # ZHToTauTau is considered as background
        # ZH_Hbb_Zll is considered as background

        p = "/eos/grif/cms/llr/store/user/tcuisset/boostedTaus/2018_MC/"
        datasets += ObjectCollection([

            ###################################### ZZ Signal ##############################################
            ###############################################################################################

            #### ZZ_SL
            Dataset("zz_sl_signal",
                folder=p + "ZZTo2Q2L",
                process=self.processes.get("zz_sl_signal"),
                xs=self.cross_section_dict["zz_sl_signal"], # genfilter_denominator_weights=True
                categorization_merging={'baseline_resolved_nobtag':1, 'boosted_bb_boostedTau': 1, 'boosted_bb_HPSTau': 1, 'resolved_1b_HPSTau': 1, 'resolved_2b_HPSTau': 1},
                categorization_batching={"resolved_2b_HPSTau" : 22, "resolved_1b_HPSTau" : 11},
                preplot_htcondor_workflow_params={"resolved_2b_HPSTau":{"request_cpus":8}},
                prefix="eos.grif.fr//",
                tags=["ul", "nanoV10", "bul", "genfilter", "nonResOnly", "signal"]),
            
            Dataset("ggZZ", # 
                folder="/grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/jobs/GGToZZTo2B2Tau_fullsim_UL18_10k/merged_NanoAOD_100MB",
                process=self.processes.get("ggZZ"),
                xs=self.cross_section_dict["ggZZ"], # genfilter_denominator_weights=True
                # categorization_merging={'baseline_resolved_nobtag':1, 'boosted_bb_boostedTau': 1, 'boosted_bb_HPSTau': 1, 'resolved_1b_HPSTau': 1, 'resolved_2b_HPSTau': 1},
                # categorization_batching={"resolved_2b_HPSTau" : 22, "resolved_1b_HPSTau" : 11},
                # preplot_htcondor_workflow_params={"resolved_2b_HPSTau":{"request_cpus":8}},
                tags=["ul", "nanoV10", "bul", "genfilter", "nonResOnly", "signal", "nonDefault"]),

            ###################################### ZZ Background ##########################################
            ###############################################################################################

            #### ZZ_SL, everything not bbtautau, used for all analyses
            Dataset("zz_sl_background",
                folder=p + "ZZTo2Q2L",
                process=self.processes.get("zz_sl_background"),
                xs=self.cross_section_dict["zz_sl"], # genfilter_denominator_weights=False
                categorization_merging={'baseline_resolved_nobtag':1, 'boosted_bb_boostedTau': 1, 'boosted_bb_HPSTau': 1, 'resolved_1b_HPSTau': 1, 'resolved_2b_HPSTau': 1},
                categorization_batching={"resolved_2b" : 22, "resolved_1b" : 11},
                prefix="eos.grif.fr//",
                tags=["ul", "nanoV10", "bul", "genfilter"]),
            
            #### ZHToTauTau
            Dataset("zh_htt",
                folder=p + "ZHToTauTau_M125",
                process=self.processes.get("zh_htt"),
                xs=self.cross_section_dict["zh_htt"],
                #secondary_dataset="zh_htt_aux",
                categorization_merging={'baseline_resolved_nobtag':1, 'boosted_bb_boostedTau': 1, 'boosted_bb_HPSTau': 1, 'resolved_1b_HPSTau': 1, 'resolved_2b_HPSTau': 1},
                categorization_batching={"resolved_2b" : 22, "resolved_1b" : 11},
                preplot_htcondor_workflow_params={"resolved_1b_HPSTau":{"request_cpus":8}, "resolved_2b_HPSTau":{"request_cpus":8}},
                prefix="eos.grif.fr//",
                tags=["ul", "nanoV10", "bul"]), 

            #### ZH_Hbb_Zll
            Dataset("zh_hbb_zll",
                folder=p + "ZH_Hbb_Zll",
                process=self.processes.get("zh_hbb"),
                xs=self.cross_section_dict["zh_hbb_zll"],
                #secondary_dataset="zh_hbb_zll_aux",
                categorization_merging={'base' : 3, '': 1},
                categorization_batching={"resolved_2b" : 11},
                preplot_htcondor_workflow_params={"resolved_2b_HPSTau":{"request_cpus":8}},
                prefix="eos.grif.fr//",
                tags=["ul", "nanoV10", "bul"]),

            #### ZZ_SL_signal but considered as background for the resonant analysis
            Dataset("zz_bbtt",
                folder=p + "ZZTo2Q2L",
                process=self.processes.get("zz_bbtt"),
                xs=self.cross_section_dict["zz_sl_signal"], # genfilter_denominator_weights=True
                categorization_merging={'baseline_resolved_nobtag':1, 'boosted_bb_boostedTau': 1, 'boosted_bb_HPSTau': 1, 'resolved_1b_HPSTau': 1, 'resolved_2b_HPSTau': 1},
                categorization_batching={"resolved_2b_HPSTau" : 22, "resolved_1b_HPSTau" : 22},
                preplot_htcondor_workflow_params={"resolved_2b_HPSTau":{"request_cpus":8}},
                prefix="eos.grif.fr//",
                tags=["ul", "nanoV10", "bul", "res", "genfilter", "resOnly", "limitedBoostedTau"]),

            ###################################### ZZ Resonant ############################################
            ###############################################################################################

            #### ZZ Resonance high mass

            *(
            Dataset(f"GluGluToXToZZTo2B2Tau_M{mass}",
                folder=p + f"GluGluToXToZZTo2B2Tau_M-{mass}", # the dash was accidently added for 2018 only in the private Nano production
                process=self.processes.get(f"ggXZZbbtt_M{mass}"),
                prefix="eos.grif.fr//",
                xs=1,
                categorization_merging={"boosted_bb_boostedTau": 4 if mass >= 1300 else 2 if mass > 900 else 1, '': 1},
                merging={
                    "boosted_bb_boostedTau" : 3 if mass >= 1300 else 2 if mass > 900 else 1
                },
                categorization_batching={"" : 22},
                preplot_htcondor_workflow_params={"resolved_2b_HPSTau":{"request_cpus":8}} if (mass >= 500 and mass <= 900) else {},
                tags=["ul", "nanoV10", "bul", "res", "signal", "resSignal"] + (["resExtra"] if mass not in [200, 1000, 2000, 3000, 4000, 5000] else ["resLimited"]))
            
            for mass in res_mass_ZZ
            ),


            ###################################### DNN training private samples ###########################
            ###############################################################################################
            Dataset("zz_bbtt_dnnTraining", # ZZ->bbtautau private sample for DNN training
                folder="/grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/DNNTrainingSamples/2018/ZZbbtt_v1_inclusive/",
                process=self.processes.get("zz_sl_signal_dnnTraining"),
                xs=self.cross_section_dict["zz_sl_signal"], # xs to be verified (lepton cuts are different in private samples)
                tags=["ul", "nanoV10", "bul", "nonResOnly", "nonDefault", "dnnTraining"]),
            Dataset("zz_bbtt_vptFilter_dnnTraining", # ZZ->bbtautau private sample for DNN training
                folder="/grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/DNNTrainingSamples/2018/ZZbbtt_v1_VptGt200/",
                process=self.processes.get("zz_sl_signal_dnnTraining"),
                xs=self.cross_section_dict["zz_bbtt_vptFilter"], # the xs should be checked
                tags=["ul", "nanoV10", "bul", "nonResOnly", "nonDefault", "dnnTraining"]),
            
            ###################################### X->YY prototype samples ###########################
            ###############################################################################################
            *(
            Dataset(f"ggXToYYbbtt_MX{mX}_MY{mY}", 
                folder=f"/grid_mnt/vol_home/llr/cms/cuisset/bbtautau/ZZbbtautau/MCGeneration/jobs/XToYYTo2B2Tau_fullsim_UL18_mergedNano/MX{mX}_MY{mY}",
                process=self.processes.get(f"ggXToYYbbtt_MX{mX}_MY{mY}"), 
                xs=1, force_pdf_to_one=True, # TODO hack
                tags=["ul", "nanoV10", "bul", "XToYY"])
            for (mX, mY) in XToYY_masses_pairs
            ),
        ])
            
        return datasets


config = Config_bul_2018_ZZ_v12("bul_2018_ZZ_v12", year=2018, ecm=13, lumi_pb=59741, isUL=True, AnalysisType="Zbb_Ztautau")
