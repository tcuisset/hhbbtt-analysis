""" Base configuration for X->ZH->bbtautau analysis (no specific year). Inherits from base_config.py """
from analysis_tools import ObjectCollection, Category, Process, Dataset, Feature, Systematic
from plotting_tools import Label
import itertools
import numpy as np
import sys

from config.base_config import get_common_processes, BaseConfig

resonant_masses_ZH = [500,600,700,800,1000,1200,1400,1600,1800,2000,2500,3000,3500,4000,4500,5000,5500,6000]
""" Masses for resonant central samples of ZH (both ZbbHtt and ZttHbb)"""
reduced_resonant_masses_ZH = [600, 800, 1000, 1500, 2000, 2500, 3000, 3500, 4000, 5000, 6000]
""" reduced set of masses to declutter plots """

def get_ZH_common_features(self):
    """ Returns the features that are common to both ZH analyses"""
    return ObjectCollection([
        # ZH
        Feature("ZH_pt", "ZH_pt", binning=(25, 0, 250),
            x_title=Label("ZH p_{T}"),
            units="GeV", tags=["cat"],
            systematics=self.all_systs),
        Feature("ZH_eta", "ZH_eta", binning=(20, -5., 5.),
            x_title=Label("ZH #eta"), tags=["cat"],
            systematics=self.all_systs),
        Feature("ZH_phi", "ZH_phi", binning=(20, -3.2, 3.2),
            x_title=Label("ZH #phi"), tags=["cat"],
            systematics=self.all_systs),
        Feature("ZH_mass", "ZH_mass", binning=(50, 0, 1000),
            x_title=Label("ZH_{bb#tau#tau} mass"),
            units="GeV", tags=["cat"],
            systematics=self.all_systs),
        Feature("ZH_mass_fine", "ZH_mass", binning=(600, 0, 3000),
            x_title=Label("ZH_{bb#tau#tau} mass"),
            units="GeV", tags=["cat"],
            systematics=self.all_systs),

        # ZH (SVFit)
        Feature("ZH_svfit_pt", "ZH_svfit_pt", binning=(30, 0, 330),
            x_title=Label("ZH p_{T} (SVFit)"),
            units="GeV", tags=["cat"],
            systematics=self.all_systs),
        Feature("ZH_svfit_eta", "ZH_svfit_eta", binning=(20, -5., 5.),
            x_title=Label("ZH #eta (SVFit)"), tags=["cat"],
            systematics=self.all_systs),
        Feature("ZH_svfit_phi", "ZH_svfit_phi", binning=(20, -3.2, 3.2),
            x_title=Label("ZH #phi (SVFit)"), tags=["cat"],
            systematics=self.all_systs),
        Feature("ZH_svfit_mass", "ZH_svfit_mass", binning=(50, 150, 1150),
            x_title=Label("ZH_{bb#tau#tau}^{SVFit} mass"),
            units="GeV", tags=["cat"],
            systematics=self.all_systs),
        Feature("ZH_svfit_mass_fine", "ZH_svfit_mass", binning=(600, 0, 3000),
            x_title=Label("ZH_{bb#tau#tau}^{SVFit} mass"),
            units="GeV", tags=["cat"],
            systematics=self.all_systs),

        # ZH KinFit
        Feature("ZHKinFit_mass", "ZHKinFit_mass", binning=(50, 150, 1150),
            get_x_title=lambda category, **kwargs: Label("ZH mass (Kin. Fit)") if "resolved" in category.get_aux("jet_category", "") else Label("ZH mass"),
            units="GeV", tags=["cat"],
            systematics=self.all_systs),
        Feature("ZHKinFit_highmass", "ZHKinFit_mass",
            binning=(79-1, 160, 2500),
            # Attempts at variable binning. Looks super ugly
            # the +1 is to include the last bin edge
            #old binning=(175, 150, 3550),
            #binning=np.concatenate([np.arange(160, 1000, 20), np.arange(1000, 1500, 50), np.arange(1500, 2000, 100), np.arange(2000, 3500+1, 500)]),
            #binning=np.concatenate([np.arange(160, 1000, 20), np.arange(1000, 1500, 50), np.arange(1500, 2000, 100), np.arange(2000, 3500+1, 500)]),
            get_x_title=lambda category, **kwargs: Label("ZH mass (Kin. Fit)") if "resolved" in category.get_aux("jet_category", "") else Label("ZH mass"),
            units="GeV", tags=["cat"],
            systematics=self.all_systs),
        Feature("ZHKinFit_mass_res", "ZHKinFit_mass", binning=(50, 150, 1150),
            get_x_title=lambda category, **kwargs: Label("ZH mass (Kin. Fit)") if "resolved" in category.get_aux("jet_category", "") else Label("ZH mass"),
            units="GeV", tags=["cat"],
            systematics=self.all_systs),
        Feature("ZHKinFit_highmass_res", "ZHKinFit_mass", binning=(175, 150, 3650),
            get_x_title=lambda category, **kwargs: Label("ZH mass (Kin. Fit)") if "resolved" in category.get_aux("jet_category", "") else Label("ZH mass"),
            units="GeV", tags=["cat"],
            systematics=self.all_systs),
        Feature("ZHKinFit_chi2", "ZHKinFit_chi2", binning=(30, 0, 50),
            x_title=Label("ZH #chi^{2} (Kin. Fit)"), tags=["cat"],
            systematics=self.all_systs),

        
        ########### Feature for datacards
        Feature("ZH_svfit_mass_res_forCards", "ZH_svfit_mass", binning=np.concatenate([np.linspace(0., 150, 25, endpoint=False), np.linspace(150, 200, 10, endpoint=False), np.linspace(200, 400, 5, endpoint=False), np.linspace(400, 600, 10, endpoint=False), np.linspace(600, 1000, 25, endpoint=False), np.linspace(1000, 1500, 50, endpoint=False), np.linspace(1500, 2500, 100, endpoint=False), np.linspace(2500, 6500, 250, endpoint=True)]),
            x_title=Label("ZH_{bb#tau#tau}^{SVFit} mass"),
            units="GeV", tags=["cards", "mass_cards"],
            systematics=self.all_systs),
        Feature("ZHKinFit_mass_res_forCards", "ZHKinFit_mass", binning=np.concatenate([np.linspace(0., 150, 25, endpoint=False), np.linspace(150, 200, 10, endpoint=False), np.linspace(200, 400, 5, endpoint=False), np.linspace(400, 600, 10, endpoint=False), np.linspace(600, 1000, 25, endpoint=False), np.linspace(1000, 1500, 50, endpoint=False), np.linspace(1500, 2500, 100, endpoint=False), np.linspace(2500, 6500, 250, endpoint=True)]),
            x_title=Label("ZH mass (Kin. Fit)"),
            units="GeV", tags=["cards", "mass_cards"],
            systematics=self.all_systs),
        
        *[Feature(f"dnn_ZHbbtt_{nbins}b", "dnn_ZHbbtt_kl_1", binning=(nbins, 0, 1+sys.float_info.epsilon),
                x_title=Label("DNN ZZ"), tags=["dnn", "blind", "dnn_nonres"]+(["dnn_limited"] if nbins in [10, 100] else []), no_save_bin_yields=True,
                systematics=self.all_systs, dnn_clamp_values=True)
            for nbins in [10, 30, 100, 500]],
        *[Feature(f"dnn_ZHbbtt_{nbins}bv", "dnn_ZHbbtt_kl_1", binning=np.concatenate([np.linspace(0., 0.5, int(nbins/10), endpoint=False), np.linspace(0.5, 0.8, int(1./10.*nbins), endpoint=False), np.linspace(0.8, 0.9, int(2/10*nbins), endpoint=False), np.linspace(0.9, 0.97, int(3/10*nbins), endpoint=False), np.linspace(0.97, 1.+sys.float_info.epsilon, int(3/10*nbins)+1, endpoint=True)]),
                x_title=Label("DNN ZH"), tags=["dnn", "blind", "dnn_nonres", f"dnn_nonres_{nbins}bv", "cards"], no_save_bin_yields=True,
                systematics=self.all_systs, dnn_clamp_values=True)
            for nbins in [500]], # variable-binning non-res DNN (for boostedTaus category)
        
        # *[Feature(f"dnn_ZHbbtt_kl_1_{mass}", f"dnn_ZHbbtt_kl_1_{mass}", binning=(10, 0, 1+sys.float_info.epsilon),
        #         x_title=Label(f"DNN ZH resonant {mass}"), tags=["dnn", "blind"],
        #         systematics=self.all_systs)
        # for mass in resonant_masses_ZH],

        *[Feature(f"dnn_ZHbbtt_{nbins}b_M{mass}", f"dnn_ZHbbtt_kl_1_{mass}", binning=(nbins, 0, 1+sys.float_info.epsilon), tags=["dnn_extra", "dnn_res", "blind", f"dnn_res_M{mass}", f"dnn_res_{nbins}b"] + (["dnn_limited"] if mass in reduced_resonant_masses_ZH else []),
                x_title=Label(f"PNN ZH {mass} GeV" if mass < 1000 else f"PNN ZH {mass/1000:g} TeV"), no_save_bin_yields=True,
                systematics=self.all_systs, resonant_mass=mass, dnn_clamp_values=True, mass=mass)
            for mass in resonant_masses_ZH for nbins in [100]],

        *[Feature(f"dnn_ZHbbtt_{nbins}bv_M{mass}", f"dnn_ZHbbtt_kl_1_{mass}", # variable binning version for auto-rebin algorithm
                # [0, 0.5, 0.8, 0.9, 0.97, 1]
                # [  50  50   100  150  150 ]
                # in case high DNN score gets rounded to 1 we want to include it, thus the highest bin includes 1. Also add one bin to the last interval as we need nbins+1 edges
                binning=np.concatenate([np.linspace(0., 0.5, int(nbins/10), endpoint=False), np.linspace(0.5, 0.8, int(1./10.*nbins), endpoint=False), np.linspace(0.8, 0.9, int(2/10*nbins), endpoint=False), np.linspace(0.9, 0.97, int(3/10*nbins), endpoint=False), np.linspace(0.97, 1.+sys.float_info.epsilon, int(3/10*nbins)+1, endpoint=True)]),
                x_title=Label(f"PNN ZH {mass} GeV" if mass < 1000 else f"PNN ZH {mass/1000:g} TeV"),  tags=["dnn", "dnn_res", "blind", f"dnn_res_M{mass}", f"dnn_res_{nbins}bv", "cards"] + (["dnn_limited"] if mass in reduced_resonant_masses_ZH else []),
                systematics=self.all_systs, no_save_bin_yields=True, resonant_mass=mass, dnn_clamp_values=True, mass=mass)
            for mass in resonant_masses_ZH for nbins in [500]],
        
        *[Feature(f"dnn_ZH_retrainedBoosted_{nbins}b_M{mass}", f"dnn_ZH_retrainedBoosted_{mass}", binning=(nbins, 0, 1+sys.float_info.epsilon), tags=["dnn", "dnn_extra", "dnn_res", "blind", "dnn_res_retrained", f"dnn_res_retrained_M{mass}", f"dnn_res_retrained_{nbins}b", "cards"] + (["dnn_limited"] if mass in resonant_masses_ZH else []),
                x_title=Label(f"PNN retrained ZH {mass} GeV" if mass < 1000 else f"PNN retrained ZH {mass/1000:g} TeV"), no_save_bin_yields=True, mass=mass,
                systematics=self.all_systs, resonant_mass=mass, dnn_clamp_values=True)
            for mass in resonant_masses_ZH for nbins in [10, 100]],
        *[Feature(f"dnn_ZH_retrainedBoosted_{nbins}bv_M{mass}", f"dnn_ZH_retrainedBoosted_{mass}", # variable binning version for auto-rebin algorithm
                # in case high DNN score gets rounded to 1 we want to include it, thus the highest bin includes 1. Also add one bin to the last interval as we need nbins+1 edges
                binning=np.concatenate([np.array([0.]), np.geomspace(1e-8, 0.1, int(0.3*nbins), endpoint=False), np.linspace(0.1, 0.9, int(0.4*nbins), endpoint=False),   1-np.geomspace(0.1, 1e-7, int(0.3*nbins)-1, endpoint=True), np.array([1.+sys.float_info.epsilon])]),
                x_title=Label(f"PNN retrained ZH {mass} GeV" if mass < 1000 else f"PNN retrained ZH {mass/1000:g} TeV"),  tags=["dnn", "dnn_res", "blind", "dnn_res_retrained", f"dnn_res_retrained_M{mass}", f"dnn_res_retrained_{nbins}bv", f"cards"] + (["dnn_limited"] if mass in reduced_resonant_masses_ZH else []),
                systematics=self.all_systs, no_save_bin_yields=True, resonant_mass=mass, dnn_clamp_values=True, mass=mass)
            for mass in resonant_masses_ZH for nbins in [300]],
    ])

def get_ZH_common_processes():
    """ Returns the processes that are common to both ZH analyses"""
    # https://leonardocolor.io/scales.html#
    # long version
    colors_res = itertools.cycle([(31, 0, 117), (4, 41, 100), (0, 55, 101), (0, 66, 106), (0, 78, 110), (0, 88, 113), (0, 99, 115), (0, 109, 115), (0, 119, 114), (0, 129, 111), (0, 139, 105), (14, 148, 99), (48, 155, 92), (78, 161, 84), (103, 165, 76), (127, 169, 68), (151, 172, 60), (174, 174, 55)])
    #short version
    colors_res = itertools.cycle([(31, 0, 117), (0, 66, 106), (0, 99, 115), (0, 129, 111), (48, 155, 92), (127, 169, 68), (174, 174, 55)])

    processes = [
        ######### Common ZbbHtt / ZttHbb backgrounds
        # ZZ_SL
        #Process("zz_sl", Label("zz_sl"), color=(130, 39, 197), parent_process="zz"),
        Process("zz_sl_background", Label("ZZ SL BKG"), color=(20, 60, 255), parent_process="zz", 
                    removeZH=True, isBkgBBTT=True, genfilter_denominator_weights=False, ProcType="Zbb_Ztautau"),
        Process("zz_bbtt", Label("ZZ_{bb#tau#tau}"), color=(0, 165, 80),  # zz_sl_signal but isSignal=False
            isSigBBTT=True, ProcType="Zbb_Ztautau", removeZH=True, genfilter_denominator_weights=True, llr_name="ZZbbtt", fatjet_bb_type="HHlike", parent_process="zz"),

        Process("zh_hbb_zqq", Label("zh_hbb_zqq"), color=(28, 130, 145), parent_process="zh"),

        # ZH includes all ZH processes that are not signal (ie not ZbbHtt, ZttHbb and resonant)
        Process("zh", Label("ZH"), color=(130, 39, 197), parent_process="higgs", llr_name="ZH"),

        ######### ZbbHtt
        # ZHToTauTau_M125 dataset with genfilter Z->bb,H->tautau
        # ONLY TO BE USED FOR NON-RESONANT (use dataset selection)
        # normalization is from theory
        Process("zh_zbb_htt_signal", Label("Z_{bb}H_{#tau#tau}"),
                ProcType="Zbb_Htautau", isSigBBTT=True, genfilter_denominator_weights=True, isSignal=True, color=(0, 165, 80), llr_name="ZbbHtt", fatjet_bb_type="HHlike", btag_extrap_type="zh_zbb_htt_signal", parent_process="all_signals"),
        Process("zh_zbb_htt_dnnTraining", Label("Z_{bb}H_{#tau#tau}"), # same as zh_zbb_htt_signal but with different name and no parent_process just to make sure it does not get included in datacards. ## Warning : gen filter is needed to exclude events with Z->anything,H->tautau + 2*b-jets
                ProcType="Zbb_Htautau", isSigBBTT=True, genfilter_denominator_weights=True, isSignal=True, color=(0, 165, 80), llr_name="ZbbHtt", fatjet_bb_type="HHlike", btag_extrap_type="zh_zbb_htt_signal"),
        # same as above but with reversed genfilter (ZH, Z->anything except bb, H->tautau)
        Process("zh_zbb_htt_background", Label("ZH (H#rightarrow#tau#tau) bkg"), parent_process='zh',
                ProcType="Zbb_Htautau", isBkgBBTT=True, genfilter_denominator_weights=True, color=(224, 190, 79)),
        # resonant
        *[Process(f"Zprime_Zh_Zbbhtautau_M{mass}", Label(f"Z' {mass} GeV" if mass < 1000 else f"Z' {mass/1000:g} TeV"), color=next(colors_res), 
                ProcType="Zbb_Htautau", isSignal=True, isBSMSignal=True, llr_name="ZprimeZbbHtt", fatjet_bb_type="HHlike", btag_extrap_type=f"Zprime_Zh_Zbbhtautau_M{mass}", parent_process="all_signals") # isSigBBTT=True, 
            for mass in resonant_masses_ZH],
        
        # background for resonant analysis (zh_zbb_htt_signal with isSignal=False, dataset is the exact same)
        # Need to be very careful with dataset selection to only include this for resonant analysis (otherwise it duplicates zh_zbb_htt_signal)
        Process("zh_zbb_htt", Label("Z_{bb}H_{#tau#tau}"), color=(0, 165, 80), 
                ProcType="Zbb_Htautau", isSigBBTT=True, genfilter_denominator_weights=True, parent_process='zh'),
        
        ######### ZttHbb
        # ZH_Hbb_Zll dataset with genfilter Z->tautau,H->bb
        Process("zh_ztt_hbb_signal", Label("Z_{#tau#tau}H_{bb}"),
                ProcType="Ztautau_Hbb", isSigBBTT=True, genfilter_denominator_weights=True, isSignal=True,  color=(100, 135, 80), llr_name="ZttHbb", fatjet_bb_type="HHlike", btag_extrap_type="zh_ztt_hbb_signal", parent_process="all_signals"),
        Process("zh_ztt_hbb_dnnTraining", Label("Z_{#tau#tau}H_{bb}"), # same as zh_ztt_hbb_signal but with different name and no parent_process just to make sure it does not get included in datacards. Also disable gen filter
                genfilter_denominator_weights=False, isSignal=True, color=(0, 165, 80), llr_name="ZttHbb", fatjet_bb_type="HHlike", btag_extrap_type="zh_ztt_hbb_signal"),
        # same as above but with reversed genfilter (Z->ll except tautau, H->bb)
        Process("zh_ztt_hbb_background", Label("ZH (Z#rightarrow ll, H#rightarrow bb) bkg"), parent_process='zh',
                ProcType="Ztautau_Hbb", isBkgBBTT=True, genfilter_denominator_weights=True, color=(224, 190, 79)),
        # resonant
        *[Process(f"Zprime_Zh_Ztautauhbb_M{mass}", Label(f"Z' {mass} GeV" if mass < 1000 else f"Z' {mass/1000:g} TeV"), color=next(colors_res),
                    ProcType="Ztautau_Hbb", isSignal=True, isBSMSignal=True, llr_name="ZprimeZttHbb", fatjet_bb_type="HHlike", btag_extrap_type=f"Zprime_Zh_Ztautauhbb_M{mass}", parent_process="all_signals") # isSigBBTT=True, 
            for mass in resonant_masses_ZH],

        # background for resonant analysis (zh_ztt_hbb_signal with isSignal=False, dataset is the exact same)
        # Need to be very careful with dataset selection to only include this for resonant analysis (otherwise it duplicates zh_ztt_hbb_signal)
        Process("zh_ztt_hbb", Label("Z_{#tau#tau}H_{bb}"), color=(0, 165, 80), 
                ProcType="Ztautau_Hbb", isSigBBTT=True, genfilter_denominator_weights=True, parent_process='zh', fatjet_bb_type="HHlike"
                ),
    ]

    process_group_names = {
        "datacard": [
            "zh_zbb_htt_signal",
            "zh_ztt_hbb_signal",
            "ttH",
            "dy",
            "vvv",
            "vbf_htt",
            "ggH_ZZ",
            "ttx",
            "vv", # this includes zz which in turn includes zz_sl
            "wh",
            "zh", # this is actually ZH processes not part of signal
            "tw",
            "singlet",
            "ewk",
            "wjets",
            "tt",
            "ggf_sm",
            "data",
        ],
        "datacard_reduced": [ # for boostedTau category where there is not enough stat in many bkgs
            "zh_zbb_htt_signal",
            "zh_ztt_hbb_signal",
            "tt",
            "dy",
            "wjets",
            "vv_v", #includes vv (& zz) & vvv
            "ttx",
            "higgs", # include wh, vbf_htt, ggH_ZZ, ttH, zh, ggf_sm
            "others", #inlucde ewk, tw, singlet
            "data",
        ],
        "datacard_res": [
            *[f"Zprime_Zh_Zbbhtautau_M{mass}" for mass in resonant_masses_ZH],
            *[f"Zprime_Zh_Ztautauhbb_M{mass}" for mass in resonant_masses_ZH],
            # "zh_zbb_htt", # ZbbHtt as background for resonant analysis -> included in zh
            # "zh_ztt_hbb", # background for resonant analysis -> included in zh
            #"zh_zbb_htt_background", # -> goes in zh
            "ttH",
            "dy",
            "vvv",
            "vbf_htt",
            "ggH_ZZ",
            "ttx",
            "vv", # this includes zz
            "wh",
            "zh", # this is actually zh_background ie ZH processes not part of signal
            # "zh_hbb_zqq", # included in zh
            #"zh_hbb", # TODO this would be included in zh but the dataset is not available
            "tw",
            "singlet",
            "ewk",
            "wjets",
            "tt",
            "ggf_sm",
            "data",
        ],
        "datacard_res_reduced": [
            *[f"Zprime_Zh_Zbbhtautau_M{mass}" for mass in resonant_masses_ZH],
            *[f"Zprime_Zh_Ztautauhbb_M{mass}" for mass in resonant_masses_ZH],
            # "zh_zbb_htt", # ZbbHtt as background for resonant analysis -> included in zh
            # "zh_ztt_hbb", # background for resonant analysis -> included in zh
            #"zh_zbb_htt_background", # -> goes in zh -> higgs
            # "zz_bbtt", -> goes into zz -> vv
            "tt",
            "dy",
            "wjets",
            "vv_v", #includes vv (& zz) & vvv
            "ttx",
            "higgs", # include wh, vbf_htt, ggH_ZZ, ttH, zh, ggf_sm
            "others", #inlucde ewk, tw, singlet
            "data",
        ],
        "full": [
            'ewk_wminus',
            'ewk_wplus',
            'ewk_z',
            'ggH_ZZ',
            'ggf_sm',
            'singlet',
            'tt_dl',
            'tt_fh',
            'tt_sl',
            'tth_bb',
            'tth_tautau',
            'ttw',
            'ttwh',
            'ttww',
            'ttwz',
            'ttz',
            'ttzh',
            'ttzz',
            'tw',
            'wh_htt',
            "dy",
            "wjets",
            'ww',
            'www',
            'wwz',
            'wz',
            'wzz',
            'zh_hbb',
            'zh_htt',
            'zz',
            'zzz',
            'data'
        ],
        "all_signals": ["zh_zbb_htt_signal", "zh_ztt_hbb_signal"] + [f"Zprime_Zh_Zbbhtautau_M{mass}" for mass in resonant_masses_ZH]+[f"Zprime_Zh_Ztautauhbb_M{mass}" for mass in resonant_masses_ZH],
        "zh_zbb_htt_signal": ["zh_zbb_htt_signal"],
        "zh_ztt_hbb_signal" : ["zh_ztt_hbb_signal"],
    }

    process_training_names = {}

    return ObjectCollection(processes), process_group_names, process_training_names


def get_ZH_process_groups(process_group_name, category, region):
    if process_group_name in ["datacard_auto", "datacard_res_auto"]:
        common = {
            **(
                {"zh_zbb_htt_signal" : None, "zh_ztt_hbb_signal":None} if process_group_name == "datacard_auto"
                else {
                    **{f"Zprime_Zh_Zbbhtautau_M{mass}":None for mass in resonant_masses_ZH},
                    **{f"Zprime_Zh_Ztautauhbb_M{mass}":None for mass in resonant_masses_ZH},
                    # "zz_bbtt":None
                }
            ),
            "dy" : None,
            "tt" : None,
            "data" : None,
        }
        if "resolved_1b" in category.name:
            if ("etau" in region.name or "mutau" in region.name):
                return { # wjets, tw, vv // ewk, singlet
                    **common,
                    "wjets":None,
                    # "tw":None,
                    "t_tW_ttX":["singlet", "tw", "ttH", "ttx"],
                    "vv_v":None,
                    "others":["wh", "zh", "ggZH", "ggH_ZZ", "ggf_sm", "ewk"], # maybe ewk should be separated (at least for tautau)
                }
            elif "tautau" in region.name:
                return { # wjets, tw, vv // ewk, singlet
                    **common,
                    "wjets_ewk":["wjets", "ewk"],
                    # "tw":None,
                    "t_tW_ttX":["singlet", "tw", "ttH", "ttx"],
                    "vv_v":None,
                    "others":["wh", "zh", "ggZH", "ggH_ZZ", "ggf_sm"], 
                }
        elif "resolved_2b" in category.name:
            if ("etau" in region.name or "mutau" in region.name):
                return { # tW, ewk // singlet, ttx, vv
                    **common,
                    "wjets":None,
                    "t_tW_ttX":["singlet", "tw", "ttH", "ttx"],
                    # "tw":None,
                    # "singlet":None,
                    # "ttX":["ttH", "ttx"],
                    "others":["vv_v", "ewk", "wh", "zh", "ggZH", "ggH_ZZ", "ggf_sm"]
                }
            elif "tautau" in region.name:
                return {
                    **common,
                    "wjets_ewk":["wjets", "ewk"],
                    # "t_tW":["singlet", "tw"],
                    # "ttX":["ttH", "ttx"],
                    "t_tW_ttX":["singlet", "tw", "ttH", "ttx"],
                    # "VH":["wh", "zh", "ggZH", "ggH_ZZ", "ggf_sm"],
                    "VV_VVV_VH":["vv_v", "wh", "zh", "ggZH", "ggH_ZZ", "ggf_sm"],
                }
        elif "boosted_bb_HPS" in category.name:
            if ("etau" in region.name or "mutau" in region.name):
                return {
                    **common,
                    "wjets_ewk":["wjets", "ewk"],
                    # "ewk":None,
                    "t_tW_ttX":["singlet", "tw", "ttH", "ttx"],
                    # "ttX":[],
                    # "vv_v":None,
                    "VV_VVV_VH":["vv_v", "wh", "zh", "ggZH", "ggH_ZZ", "ggf_sm"],
                }
            elif "tautau" in region.name:
                return {
                    **common,
                    "vv_v":None,
                    # "ewk":None, # ewk is non-nregliible in ZttHbb but negligible in ZbbHtt
                    "higgs": None,#["wh", "zh", "ggZH", "ggH_ZZ", "ggf_sm"],
                    # "ttX":["ttH", "ttx"],
                    "others":["wjets", "tw", "singlet", "ewk", "ttx"]
                }
        elif "boosted_bb_boostedTau" in category.name:
            #if ("etau" in region.name or "mutau" in region.name):
                return { # [wjets, VV_V, tw, ttX=ttH,ttx ewk, others=singlet,wh,zh]
                    **common,
                    "wjets":None,
                    "vv_v":None,
                    "t_tW_ttX":["singlet", "tw", "ttH", "ttx"],
                    #"ttX":[],
                    "others":["ewk", "wh", "zh", "ggZH", "ggH_ZZ", "ggf_sm"]
                }
    return None

