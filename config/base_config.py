# Put all processes that are not specific to the ZZ or ZH analysis here
from analysis_tools import ObjectCollection, Category, Process, Dataset, Feature, Systematic
from analysis_tools.utils import DotDict
from analysis_tools.utils import join_root_selection as jrs
from plotting_tools import Label
from collections import OrderedDict

from cmt.config.base_config import Config as cmt_config
from cmt.base_tasks.base import Task

from config.xs_config import cross_section_dict

import math
import numpy as np

def get_common_processes():
    # fatjet_bb_type : determines which kind of bkg SFs for ParticleNet is used
    # btag_extrap_type : determines which of the b-tag reshaping extrapolation factors are used (dy, ttbar, wjets, others, res_signal)
    processes = [
        # W. Process type is DY-like (not sure why, but doing same as HH resonant analysis)
        Process("wjets", Label("Wjets"), color=(244, 44, 4), parent_process="all_background", llr_name="WJets", fatjet_bb_type="DYlike", btag_extrap_type="wjets"),

        Process("wjets_ht1", Label("Wjets HT1"), color=(5, 87, 92), 
                parent_process="wjets"),
        Process("wjets_ht2", Label("Wjets HT2"), color=(54, 125, 135), 
                parent_process="wjets"),
        Process("wjets_ht3", Label("Wjets HT3"), color=(77, 149, 167), 
                parent_process="wjets"),
        Process("wjets_ht4", Label("Wjets HT4"), color=(99, 173, 199), 
                parent_process="wjets"),
        Process("wjets_ht5", Label("Wjets HT5"), color=(144, 221, 244), 
                parent_process="wjets"),
        Process("wjets_ht6", Label("Wjets HT6"), color=(127, 232, 214), 
                parent_process="wjets"),
        Process("wjets_ht7", Label("Wjets HT7"), color=(109, 243, 187), 
                parent_process="wjets"),
        Process("wjets_ht8", Label("Wjets HT8"), color=(126, 238, 124), 
                parent_process="wjets"),

        Process("wjets_fxfx", Label("Wjets FXFX"), color=(5, 87, 92), 
                parent_process="wjets"),
        Process("wjets_mlm", Label("Wjets MLM"), color=(54, 125, 135), 
                parent_process="wjets"),
        Process("wjets_fxfx_0j", Label("Wjets FXFX 0j"), color=(77, 149, 167), 
                parent_process="wjets"),
        Process("wjets_fxfx_1j", Label("Wjets FXFX 1j"), color=(99, 173, 199), 
                parent_process="wjets"),
        Process("wjets_fxfx_2j", Label("Wjets FXFX 2j"), color=(144, 221, 244), 
                parent_process="wjets"),
        Process("wjets_mlm_1j", Label("Wjets MLM 1j"), color=(127, 232, 214), 
                parent_process="wjets"),
        Process("wjets_mlm_2j", Label("Wjets MLM 2j"), color=(109, 243, 187), 
                parent_process="wjets"),
        Process("wjets_mlm_3j", Label("Wjets MLM 3j"), color=(126, 238, 124), 
                parent_process="wjets"),
        Process("wjets_mlm_4j", Label("Wjets MLM 4j"), color=(126, 238, 124), 
                parent_process="wjets"),

        # DY
        Process("dy", Label("DY"), color=(255, 149, 5), parent_process="all_background", llr_name="DY", isDY=True, fatjet_bb_type="DYlike", btag_extrap_type="dy"),

        Process("dy_incl", Label("DY Incl"), color=(0, 165, 80), 
                parent_process="dy", isDY=True),
        Process("dy_ptz1", Label("DY PtZ1"), color=(86, 3, 173), 
                parent_process="dy", isDY=True),
        Process("dy_ptz2", Label("DY PtZ2"), color=(109, 53,186), 
                parent_process="dy", isDY=True),
        Process("dy_ptz3", Label("DY PtZ3"), color=(131, 103,199), 
                parent_process="dy", isDY=True),
        Process("dy_ptz4", Label("DY PtZ4"), color=(179, 161, 232), 
                parent_process="dy", isDY=True),
        Process("dy_ptz5", Label("DY PtZ5"), color=(210, 208, 237), 
                parent_process="dy", isDY=True),
        Process("dy_ptz6", Label("DY PtZ6"), color=(225, 232, 239), 
                parent_process="dy", isDY=True),
        Process("dy_0j", Label("DY 0j"), color=(91, 179, 207), 
                parent_process="dy", isDY=True),
        Process("dy_1j", Label("DY 1j"), color=(109, 243, 187), 
                parent_process="dy", isDY=True),
        Process("dy_2j", Label("DY 2j"), color=(83, 223, 124), 
                parent_process="dy", isDY=True),

        # EWK
        Process("ewk_z",      Label("EWK Z"),     color=(255, 230, 0), parent_process="ewk", fatjet_bb_type="DYlike"),
        Process("ewk_wplus",  Label("EWK W^{+}"), color=(255, 230, 0), parent_process="ewk"),
        Process("ewk_wminus", Label("EWK W^{-}"), color=(255, 230, 0), parent_process="ewk"),
        Process("ewk", Label("EWK"), color=(255, 230, 0), parent_process="others", llr_name="EWK", fatjet_bb_type="DYlike"),

        Process("wjets_ewk", Label("W+jets, EWK Z"), color=(244, 44, 4), llr_name="EWK", fatjet_bb_type="DYlike"), # putting llr_name is just to get lumi lnN

        # TT
        Process("tt_dl", Label("t#bar{t} DL"), color=(40, 194, 255), parent_process="tt"),
        Process("tt_sl", Label("t#bar{t} SL"), color=(40, 194, 255), parent_process="tt"),
        Process("tt_fh", Label("t#bar{t} FH"), color=(40, 194, 255), parent_process="tt"),
        Process("tt", Label("t#bar{t}"), color=(40, 194, 255), parent_process="all_background", llr_name="TT", fatjet_bb_type="TTlike", btag_extrap_type="tt"),
        
        # single-top, top+W 
        Process("tw", Label("t+W"), color=(255, 100, 0), parent_process="tx", llr_name="TW", fatjet_bb_type="TTlike"), # actually quite significant in some categories
        Process("singlet", Label("st"), color=(255, 255, 0), parent_process="tx", llr_name="singleT", fatjet_bb_type="TTlike"), # pretty negligible
        Process("tx", Label("t+X"), color=(255, 230, 0), parent_process="others", llr_name="TX"),

        # VV
        Process("zz", Label("ZZ"), color=(20, 60, 255), parent_process="vv"),
        Process("wz", Label("WZ"), color=(20, 60, 255), parent_process="vv"),
        Process("ww", Label("WW"), color=(20, 60, 255), parent_process="vv"),
        Process("vv", Label("VV"), color=(20, 60, 255), parent_process="vv_v", llr_name="VV"),
        # VVV
        Process("zzz", Label("ZZZ"), color=(20, 60, 255), parent_process="vvv"),
        Process("wzz", Label("WZZ"), color=(20, 60, 255), parent_process="vvv"),
        Process("www", Label("WWW"), color=(20, 60, 255), parent_process="vvv"),
        Process("wwz", Label("WWZ"), color=(20, 60, 255), parent_process="vvv"), 
        Process("vvv", Label("VVV"), color=(20, 60, 255), parent_process="vv_v", llr_name="VVV"),
        Process("vv_v", Label("VV(V)"), color=(20, 60, 255), parent_process="all_background", fatjet_bb_type="DYlike", llr_name="VV"), # will apply DY PNet SFs except where there is a Z->bb at gen level
        # Process("vv_v_noParent", Label("VV(V)"), color=(20, 60, 255), fatjet_bb_type="DYlike", llr_name="VV"), # just for process_group_name

        Process("VH", Label("VH"), color=(20, 60, 255), fatjet_bb_type="DYlike"), # FeatureHistogram only. 
        Process("VV_VVV_VH", Label("VV(V), VH"), color=(20, 60, 255), fatjet_bb_type="DYlike", llr_name="VV"), # FeatureHistogram only. Used in boosted categories

        # TTX
        Process("ttw", Label("TTW"), color=(4, 240, 106), parent_process="ttx"),
        Process("ttz", Label("TTZ"), color=(4, 240, 106), parent_process="ttx"),
        Process("ttww", Label("TTWW"), color=(4, 240, 106), parent_process="ttx"),
        Process("ttwz", Label("TTWZ"), color=(4, 240, 106), parent_process="ttx"),
        Process("ttwh", Label("TTWH"), color=(4, 240, 106), parent_process="ttx"),
        Process("ttzh", Label("TTZH"), color=(4, 240, 106), parent_process="ttx"),
        Process("ttzz", Label("TTZZ"), color=(4, 240, 106), parent_process="ttx"),
        Process("ttx", Label("TTX"), color=(4, 240, 106), parent_process="all_background", llr_name="TTX", fatjet_bb_type="TTlike"),

        Process("ttX", Label("tt+X"), color=(4, 240, 106)), # FeatureHistogram only. For boosted categories
        Process("t_tW_ttX", Label("t, tW, ttX"), color=(4, 240, 106), fatjet_bb_type="TTlike", llr_name="TTX"), # FeatureHistogram only. For boosted categories
        
        # zh_hbb_zqq : is defined in ZZ and ZH configs
        Process("ggZH", Label("ggZH"), color=(130, 39, 197), parent_process="higgs", llr_name="ZH",),
        # WH_htt
        Process("wh_htt", Label("wh_htt"), color=(130, 39, 197), parent_process="wh"),
        Process("wh", Label("WH"), color=(130, 39, 197), parent_process="higgs", llr_name="WH", fatjet_bb_type="DYlike"),
        # VBF_htt
        Process("vbf_htt", Label("vbf_htt"), color=(130, 39, 197), parent_process="higgs", llr_name="qqH"),
        # ggHZZ
        Process("ggH_ZZ", Label("ggH_ZZ"), color=(130, 39, 197), parent_process="higgs", llr_name="ggH", fatjet_bb_type="HHlike"),
        Process("ggH_bb", Label("ggH_bb"), color=(130, 39, 197), parent_process=None, llr_name="ggH", fatjet_bb_type="HHlike"),
        # ttH_hbb
        Process("tth_bb", Label("t#bar{t}H bb"), color=(130, 39, 197), parent_process="ttH"),
        Process("tth_tautau", Label("t#bar{t}H #tau#tau"), color=(130, 39, 197), parent_process="ttH"),
        Process("tth_nonbb", Label("t#bar{t}H nonbb"), color=(130, 39, 197), parent_process=None, remove_Htautau=True),
        Process("ttH", Label("t#bar{t}H"), color=(130, 39, 197), parent_process="higgs", llr_name="ttH", fatjet_bb_type="TTlike"),
        # ggHH
        Process("ggf_sm", Label("HH_{ggF}"), color=(130, 39, 197), isSignal=False, parent_process="higgs", llr_name="ggHH_kl_1_kt_1_hbbhtt", fatjet_bb_type="HHlike"),
        Process("higgs", Label("Higgs"), color=(130, 39, 197), parent_process="all_background", llr_name="Higgs"),

        Process("others", Label("Others"), color=(255, 200, 30),
            parent_process="all_background", llr_name="Others", btag_extrap_type="others"),
        
        Process("tt_ht", Label("t#bar{t} HT-binned"), color=(40, 194, 255), btag_extrap_type="tt"), # no parent process to not include in general plots
        Process("tt_ht600", Label("t#bar{t} 600<HT<800"), color=(40, 194, 255), parent_process="tt_ht", btag_extrap_type="tt"), 
        Process("tt_ht800", Label("t#bar{t} 800<HT<1200"), color=(40, 194, 255), parent_process="tt_ht", btag_extrap_type="tt"), 
        Process("tt_ht1200", Label("t#bar{t} 1200<HT<2500"), color=(40, 194, 255), parent_process="tt_ht", btag_extrap_type="tt"), 
        
        Process("qcd_mc", Label("QCD (MC)"), color=(255, 143, 171)),
        Process("qcd_mc_ht500", Label("QCD (MC) 500<HT<700"), color=(255, 229, 236), parent_process="qcd_mc"),
        Process("qcd_mc_ht700", Label("QCD (MC) 700<HT<1000"), color=(255, 194, 209), parent_process="qcd_mc"),
        Process("qcd_mc_ht1000", Label("QCD (MC) 1000<HT<1500"), color=(255, 179, 198), parent_process="qcd_mc"),
        Process("qcd_mc_ht1500", Label("QCD (MC) 1500<HT<2000"), color=(255, 143, 171), parent_process="qcd_mc"),
        Process("qcd_mc_ht2000", Label("QCD (MC) HT>2000"), color=(251, 111, 146), parent_process="qcd_mc"),

        Process("ggHH_bbVV", Label("ggHH#to bbVV(4q)"), color=(40, 194, 150)),
        Process("wminush_hbb_wlnu", Label("W^-H (l#nu bb)"), color=(200, 194, 150), btag_extrap_type="others"),
        Process("wminush_hbb_wqq", Label("W^-H (qq bb)"), color=(200, 50, 150), btag_extrap_type="others"),

        # Data
        Process("data", Label("Data"), color=(0, 0, 0), isData=True),
        Process("data_tau", Label("Data"), color=(0, 0, 0), parent_process="data", isData=True),
        Process("data_etau", Label("Data"), color=(0, 0, 0), parent_process="data", isData=True),
        Process("data_mutau", Label("Data"), color=(0, 0, 0), parent_process="data", isData=True),
        Process("data_met", Label("Data"), color=(0, 0, 0), parent_process="data", isData=True),

        # unused currently for ZZ/ZH analysis
        Process("ggf", Label("HH_{ggF}"), color=(130, 39, 197), isSignal=False, llr_name="ggH", fatjet_bb_type="HHlike",
            parent_process="all_background"),
        Process("ggf_0_1", Label("HH_{ggF}^{(0, 1)}"), color=(0, 0, 0), isSignal=False,
            parent_process="ggf"),
        Process("ggf_2p45_1", Label("HH_{ggF}^{(2.45, 1)}"), color=(0, 0, 0), isSignal=False,
            parent_process="ggf"),
        Process("ggf_5_1", Label("HH_{ggF}^{(5, 1)}"), color=(0, 0, 0), isSignal=False,
            parent_process="ggf"),

        # unused currently for ZZ/ZH analysis
        Process("vbf", Label("HH_{VBF}"), color=(0, 0, 0), isSignal=False, llr_name="qqH", fatjet_bb_type="HHlike"),
        Process("vbf_sm", Label("HH_{VBF}"), color=(0, 0, 0), isSignal=False, parent_process="vbf"),
        Process("vbf_0p5_1_1", Label("HH_{VBF}^{(0.5,1,1)}"), color=(0, 0, 0),
            isSignal=False, parent_process="vbf"),
        Process("vbf_1p5_1_1", Label("HH_{VBF}^{(1.5,1,1)}"), color=(0, 0, 0),
            isSignal=False, parent_process="vbf"),
        Process("vbf_1_0_1", Label("HH_{VBF}^{(1,0,1)}"), color=(255, 153, 0),
            isSignal=False, parent_process="vbf"),
        Process("vbf_1_1_0", Label("HH_{VBF}^{(1,1,0)}"), color=(0, 0, 0),
            isSignal=False, parent_process="vbf"),
        Process("vbf_1_1_2", Label("HH_{VBF}^{(1,1,2)}"),
            color=(0, 0, 0), isSignal=False, parent_process="vbf"),
        Process("vbf_1_2_1", Label("HH_{VBF}^{(1,2,1)}"),
            color=(255, 102, 102), isSignal=False, parent_process="vbf"),

        Process("all_background", Label("Background"), color=(0, 0, 255), parent_process="all_processes", btag_extrap_type="others"), # btag_extrap_type will be set to something else on some child processes and will take precedence
        Process("all_signals", Label("All signals (not really meaningful to plot)"), color=(0, 0, 255), parent_process="all_processes"),
        Process("all_processes", Label("All processes (meaningless to plot)"), color=(0, 0, 255)),
    ]

    process_group_names = {
        "data_tau": [
            "data_tau",
        ],
        "data_etau": [
            "data_etau",
        ],
        "bkg": [
            "tt_dl",
        ],
        "signal": [
            "ggf_sm",
        ],
        "data_bkg": [ # mostly used for FeaturePlot2D (ie plotting jet veto maps)
            "data",
            "all_background"
        ],
        "etau": [
            "tt_dl",
            "tt_sl",
            "tt_fh",
            "dy",
            "others",
            "data_etau",
        ],
        "mutau": [
            "tt_dl",
            "tt_sl",
            "tt_fh",
            "dy",
            "others",
            "data_mutau",
        ],
        "mutau_tmp": [
            "tt_dl",
            "tt_sl",
            "tt_fh",
            "dy",
            "wjets",
            "data_mutau",
        ],
        "tautau": [
            "tt_dl",
            "tt_sl",
            "tt_fh",
            "dy",
            "others",
            "data_tau",
        ],
        "vbf": [
            "vbf_sm",
            "vbf_0p5_1_1",
            "vbf_1p5_1_1",
            "vbf_1_0_1",
            "vbf_1_1_0",
            "vbf_1_1_2",
            "vbf_1_2_1"
        ],
        "ggf": [
            "ggf_sm",
            "ggf_0_1",
            "ggf_2p45_1",
            "ggf_5_1",
        ],
    }

    process_training_names = {
        "default": [
            "ggf_sm",
            "dy"
        ]
    }

    return ObjectCollection(processes), process_group_names, process_training_names

class BaseConfig(cmt_config):
    def __init__(self, *args, **kwargs):
        self.tauId_algo = "idDeepTau2017v2p1"
        self.add_bjet_id(kwargs["year"], kwargs.get("runPeriod", None), "DeepFlavB")
        self.channels = self.add_channels()
        self.regions = self.add_regions()
        self.categories = self.add_categories()
        self.cross_section_dict = cross_section_dict
        self.year_period = str(kwargs["year"]) + kwargs.get("runPeriod", "")
        super().__init__(*args, **kwargs)
        # propagating fatjet_bb_type to every process. If a process does not have it, take it from a parent process
        for process in self.processes:
            upper_process = process
            fatjet_bb_type = None
            while fatjet_bb_type is None and upper_process.parent_process is not None:
                fatjet_bb_type = upper_process.get_aux("fatjet_bb_type")
                upper_process = self.processes.get(upper_process.parent_process)
            if fatjet_bb_type is not None:
                process.aux["fatjet_bb_type"] = fatjet_bb_type
        # same for btag_extrap_type
        for process in self.processes:
            upper_process = process
            btag_extrap_type = None
            while btag_extrap_type is None and upper_process.parent_process is not None:
                btag_extrap_type = upper_process.get_aux("btag_extrap_type")
                upper_process = self.processes.get(upper_process.parent_process)
            if btag_extrap_type is not None:
                process.aux["btag_extrap_type"] = btag_extrap_type

    def join_selection_channels(self, selection):
        """ Takes a dict channel -> [selection], where the list of selections is first and-ed (with parentheses) 
        and makes a selection (etau && selection[etau]) || (mutau && selection[mutau]) || (tautau && selection[tautau])
        Channel selections are taken from self.channels.selection (aka pairType)
        """
        return jrs([jrs(jrs(selection[ch], op="and"), self.channels.get(ch).selection, op="and")
            for ch in selection.keys()], op="or")

    def combine_selections_per_channel(self, selection1, selection2):
        selection = DotDict()
        for channel in selection1:
            selection[channel] = jrs(jrs(selection1[channel], op="and"),
                jrs(selection2[channel], op="and"), op="or")
        return selection

    def add_regions(self):
        selection = OrderedDict()
        region_names = ["OS iso", "OS inv. iso", "SS iso", "SS inv. iso"]

        if self.useBoostedTaus:
            dau1_iso = f"isBoostedTau ? dau1_rawIdDeepTauVSjet >= {self.deepboostedtau.vsjet.LooseWisc} : dau1_idDeepTau2017v2p1VSjet >= {self.deeptau.vsjet.Medium}"
            """ Medium isolation of dau1 (for tautau channel) """
            dau2_iso = f"isBoostedTau ? dau2_rawIdDeepTauVSjet >= {self.deepboostedtau.vsjet.LooseWisc} : dau2_idDeepTau2017v2p1VSjet >= {self.deeptau.vsjet.Medium}"
            """ Medium isolation of dau2 """
            dau2_loosenedIso = [
                f"isBoostedTau ? dau2_rawIdDeepTauVSjet >= {self.deepboostedtau.vsjet.VLooseQCD} : dau2_idDeepTau2017v2p1VSjet >= {self.deeptau.vsjet.VVVLoose}", 
                f"isBoostedTau ? dau2_rawIdDeepTauVSjet < {self.deepboostedtau.vsjet.LooseWisc} : dau2_idDeepTau2017v2p1VSjet < {self.deeptau.vsjet.Medium}"]
            """ Loosened isolation for QCD reduced isolation control region """
            
        else:
            dau1_iso = f"dau1_idDeepTau2017v2p1VSjet >= {self.deeptau.vsjet.Medium}"
            """ Medium isolation of dau1 (for tautau channel) """
            dau2_iso = f"dau2_idDeepTau2017v2p1VSjet >= {self.deeptau.vsjet.Medium}"
            """ Medium isolation of dau2 """
            dau2_loosenedIso = [
                f"dau2_idDeepTau2017v2p1VSjet >= {self.deeptau.vsjet.VVVLoose}", 
                f"dau2_idDeepTau2017v2p1VSjet < {self.deeptau.vsjet.Medium}"]
            """ Loosened isolation for QCD reduced isolation control region """

        selection["os_iso"] = {
            "mutau": ["isOS == 1", dau2_iso],
            "etau": ["isOS == 1", dau2_iso],
            "tautau": ["isOS == 1",
                dau1_iso,
                dau2_iso],
        }
        selection["os_inviso"] = {
            "mutau": ["isOS == 1", *dau2_loosenedIso],
            "etau": ["isOS == 1", *dau2_loosenedIso],
            "tautau": ["isOS == 1",
                dau1_iso,
                *dau2_loosenedIso],
        }
        selection["ss_iso"] = {
            "mutau": ["isOS == 0", dau2_iso],
            "etau": ["isOS == 0", dau2_iso],
            "tautau": ["isOS == 0",
                dau1_iso,
                dau2_iso],
        }
        selection["ss_inviso"] = {
            "mutau": ["isOS == 0", *dau2_loosenedIso],
            "etau": ["isOS == 0", *dau2_loosenedIso],
            "tautau": ["isOS == 0",
                dau1_iso,
                *dau2_loosenedIso],
        }
        regions = []
        for ikey, qcd_key in enumerate(selection): # os_iso, os_inviso, etc
            regions.append(Category(qcd_key, label=Label(region_names[ikey]),
                selection=self.join_selection_channels(selection[qcd_key])))
            for channel in self.channels:
                if not channel.name in selection[qcd_key]: continue # some channels like emu do not have proper QCD ABCD regions
                regions.append(Category("_".join([channel.name, qcd_key]), # etau_os_iso for example
                    label=Label(", ".join([channel.label.root, region_names[ikey]])),
                    selection=jrs(channel.selection,
                        jrs(selection[qcd_key][channel.name], op="and"), op="and")))
                for tau_name, tau_cut in [("boostedTaus", "isBoostedTau"), ("HPSTaus", "!isBoostedTau")]:
                    regions.append(Category("_".join([channel.name, tau_name, qcd_key]), # etau_boostedTaus_os_iso
                        label=Label(", ".join([channel.label.root, region_names[ikey], tau_cut])),
                        selection=jrs([
                                channel.selection,
                                jrs(selection[qcd_key][channel.name], op="and"),
                                tau_cut
                        ], op="and")))
                
                if channel.name == "etau" or channel.name=="mutau": # cross trigger region debug
                    regions.append(Category("_".join([channel.name, "HPSTaus", "crossTrigger", qcd_key]), # etau_HPSTaus_crossTrigger_os_iso
                        label=Label(", ".join([channel.label.root, region_names[ikey], "!isBoostedTau"])),
                        selection=jrs([
                                channel.selection,
                                jrs(selection[qcd_key][channel.name], op="and"),
                                "!isBoostedTau",
                                "pairType == 0 ? dau1_pt <  26 : (pairType == 1 ? dau1_pt<33 : false)" # 2018 etau only (other channels should check)
                        ], op="and")))
                    
                    regions.append(Category("_".join([channel.name, "HPSTaus", "crossTrigger", "TightVSe", qcd_key]), # etau_HPSTaus_crossTrigger_os_iso
                        label=Label(", ".join([channel.label.root, region_names[ikey], "!isBoostedTau"])),
                        selection=jrs([
                                channel.selection,
                                jrs(selection[qcd_key][channel.name], op="and"),
                                "!isBoostedTau",
                                "pairType == 0 ? dau1_pt <  26 : (pairType == 1 ? dau1_pt<33 : false)", # 2018 etau only (other channels should check)
                                "dau2_idDeepTau2017v2p1VSe >= 6 "
                        ], op="and")))
                regions.append(Category("_".join([channel.name, "evenEvents", qcd_key]), # etau_evenEvents_os_iso for example
                    label=Label(", ".join([channel.label.root, "event events", region_names[ikey]])),
                    selection=jrs([
                        channel.selection,
                        " event % 2 == 0",
                        jrs(selection[qcd_key][channel.name], op="and"),
                    ], op="and")))
                regions.append(Category("_".join([channel.name, "oddEvents", qcd_key]), 
                    label=Label(", ".join([channel.label.root, "odd events", region_names[ikey]])),
                    selection=jrs([
                        channel.selection,
                        " event % 2 != 0",
                        jrs(selection[qcd_key][channel.name], op="and"),
                    ], op="and")))
        
        # trying inverting both boostedTau scores for boostedTau tautau inviso (tautau only)
        boostedTau_dau12_doubleInversion_loosenedIso = [ # for boostedTaus :  VLooseQCD <= dau1 < LooseWisc && VLooseQCD <= dau2 < LooseWisc.           For HPS same as usual
                f"isBoostedTau ? dau1_rawIdDeepTauVSjet >= {self.deepboostedtau.vsjet.VLooseQCD} : dau1_idDeepTau2017v2p1VSjet >= {self.deeptau.vsjet.Medium}", 
                f"isBoostedTau ? dau1_rawIdDeepTauVSjet < {self.deepboostedtau.vsjet.LooseWisc} : dau1_idDeepTau2017v2p1VSjet >= {self.deeptau.vsjet.Medium}",
                f"isBoostedTau ? dau2_rawIdDeepTauVSjet >= {self.deepboostedtau.vsjet.VLooseQCD} : dau2_idDeepTau2017v2p1VSjet >= {self.deeptau.vsjet.VVVLoose}", 
                f"isBoostedTau ? dau2_rawIdDeepTauVSjet < {self.deepboostedtau.vsjet.LooseWisc} : dau2_idDeepTau2017v2p1VSjet < {self.deeptau.vsjet.Medium}",
        ]
        selection_boostedTaus_doubleInversion = {
            "os_iso" : selection["os_iso"],
            "os_inviso" : {
                "mutau": ["isOS == 1", *dau2_loosenedIso], # identical
                "etau": ["isOS == 1", *dau2_loosenedIso], # identical
                "tautau": ["isOS == 1",
                    *boostedTau_dau12_doubleInversion_loosenedIso],
            },
            "ss_iso" : selection["ss_iso"],
            "ss_inviso" : {
                "mutau": ["isOS == 0", *dau2_loosenedIso], # identical
                "etau": ["isOS == 0", *dau2_loosenedIso], # identical
                "tautau": ["isOS == 0",
                    *boostedTau_dau12_doubleInversion_loosenedIso],
            },
        }
        # making wider inviso
        boostedTau_dau12_doubleWideInversion_loosenedIso = jrs(  # for boostedTaus :  VLooseQCD <= dau1 < LooseWisc OR VLooseQCD <= dau2 < LooseWisc.           For HPS same as usual
                jrs(
                    f"isBoostedTau ? dau1_rawIdDeepTauVSjet >= {self.deepboostedtau.vsjet.VLooseQCD} : dau1_idDeepTau2017v2p1VSjet >= {self.deeptau.vsjet.Medium}", 
                    f"isBoostedTau ? dau1_rawIdDeepTauVSjet < {self.deepboostedtau.vsjet.LooseWisc} : dau1_idDeepTau2017v2p1VSjet >= {self.deeptau.vsjet.Medium}",
                op="and"),
                jrs(
                    f"isBoostedTau ? dau2_rawIdDeepTauVSjet >= {self.deepboostedtau.vsjet.VLooseQCD} : dau2_idDeepTau2017v2p1VSjet >= {self.deeptau.vsjet.VVVLoose}", 
                    f"isBoostedTau ? dau2_rawIdDeepTauVSjet < {self.deepboostedtau.vsjet.LooseWisc} : dau2_idDeepTau2017v2p1VSjet < {self.deeptau.vsjet.Medium}",
                op="and")
            , op="or")
        
        selection_boostedTaus_doubleWideInversion = {
            "os_iso" : selection["os_iso"],
            "os_inviso" : {
                "mutau": ["isOS == 1", *dau2_loosenedIso], # identical
                "etau": ["isOS == 1", *dau2_loosenedIso], # identical
                "tautau": ["isOS == 1",
                    boostedTau_dau12_doubleWideInversion_loosenedIso],
            },
            "ss_iso" : selection["ss_iso"],
            "ss_inviso" : {
                "mutau": ["isOS == 0", *dau2_loosenedIso], # identical
                "etau": ["isOS == 0", *dau2_loosenedIso], # identical
                "tautau": ["isOS == 0",
                    boostedTau_dau12_doubleWideInversion_loosenedIso],
            },
        }

        for ikey, qcd_key in enumerate(selection_boostedTaus_doubleInversion): # tautau_doubleInversion_os_iso, os_inviso, etc
            channel = self.channels.get("tautau")
            regions.append(Category("_".join([channel.name, "doubleInversion", qcd_key]), 
                label=Label(", ".join([channel.label.root, 'double inversion', region_names[ikey]])),
                selection=jrs(channel.selection,
                    jrs(selection_boostedTaus_doubleInversion[qcd_key][channel.name], op="and"), op="and")))
            regions.append(Category("_".join([channel.name, "doubleWideInversion", qcd_key]), 
                label=Label(", ".join([channel.label.root, 'double wide inversion', region_names[ikey]])),
                selection=jrs(channel.selection,
                    jrs(selection_boostedTaus_doubleWideInversion[qcd_key][channel.name], op="and"), op="and")))

        for channel in self.channels:
            regions.append(Category(f"{channel.name}_os", # ex: etau_os
                label=f"{channel.label.root}, OS (no QCD isolation cut)",
                selection=jrs(channel.selection,
                    "isOS == 1")))
            regions.append(Category(f"{channel.name}_ss", # etau_ss
                label=f"{channel.label.root}, SS (no QCD isolation cut)",
                selection=jrs(channel.selection,
                    "isOS == 0", op="and")))
            
            regions.append(Category(f"{channel.name}", # ex: etau
                label=f"{channel.label.root} (SR + BCD QCD control regions)",
                selection=channel.selection))
            
        # special regions
        regions.append(Category("base", label="Base (no selections)", selection="1"))
        regions.append(Category(f"baseline_region",
            label="baseline etau+mutau+tautau",
            selection="pairType>=0 && pairType <= 2"))
        regions.append(Category(f"baseline_hem_affected",
            label="EraCD - baseline etau+mutau+tautau",
            selection="pairType>=0 && pairType <= 2 && hem_affected_run"))
        regions.append(Category(f"HPS_nobtag",
            label="HPSTaus no b-tagging",
            selection="bjet1_JetIdx>=0 && bjet2_JetIdx>=0 && (!isBoostedTau) && (pairType >= 0)"))
        regions.append(Category(f"emu_pnet_os",
            label="e#mu OS PNetXbb",
            selection="pairType==3 && isOS==1 && jetCategory==2"))
        return ObjectCollection(regions)

    def add_channels(self):
        channels = [
            Category("mutau", Label("#tau_{#mu}#tau_{h}"), selection="pairType == 0"),
            Category("etau", Label("#tau_{e}#tau_{h}"), selection="pairType == 1"),
            Category("tautau", Label("#tau_{h}#tau_{h}"), selection="pairType == 2"),
            Category("emu", Label("e#mu"), selection="pairType == 3"),
        ]
        return ObjectCollection(channels)
    
    def get_bjets_requirements(self):
        """ Compute the requirements for btagging for the different categories.
        Returns dict with keys req_1b, req_2b, req_ll 
        Uses self.btag_algo_wps
        """
        reqs = DotDict()
        btag = "Jet_btagDeepFlavB.at(bjet{}_JetIdx)"
        #btag = "bjet{}_btagDeepFlavB"
        df = lambda i, op, wp: "{} {} {}".format(btag.format(i), op, self.btag_algo_wps[wp])
        reqs.req_1b = jrs(jrs(df(1, ">", "medium"), df(2, "<", "medium"), op="and"),
                jrs(df(1, "<", "medium"), df(2, ">", "medium"), op="and"), op="or")  # exactly one b jet passes medium (for res1b)
        reqs.req_2b = jrs(df(1, ">", "medium"), df(2, ">", "medium")) # both bjets pass medium (for res2b)
        reqs.req_1or2b = jrs(df(1, ">", "medium"), df(2, ">", "medium"), op="or") # at least one b jets passes medium (res1b | res2b), for orthogonality of boosted with resolved
        reqs.req_ll = jrs(df(1, ">", "loose"), df(2, ">", "loose")) # both bjets pass loose (for old boosted, not used now) 

        # TODO see if there is SFs applying here and if we need to use {{ ... }} syntax to have migrating events
        self.boosted_bb_tagging_wp = self.particleNetMD_legacy.low
        # non flat ntuples : 
        # reqs.boosted_pnet = f"(FatJet_particleNetLegacy_Xbb.at(fatjet_JetIdx)/(FatJet_particleNetLegacy_Xbb.at(fatjet_JetIdx)+FatJet_particleNetLegacy_QCD.at(fatjet_JetIdx)) >= {self.boosted_bb_tagging_wp})"
        reqs.boosted_pnet = f"(fatjet_particleNetLegacy_Xbb/(fatjet_particleNetLegacy_Xbb+fatjet_particleNetLegacy_QCD) >= {self.boosted_bb_tagging_wp})"
        return reqs
    
    def get_categories_requirements(self):
        """ Requirements for selecting res1b, res2b & boosted categories """
        
        bjets = self.get_bjets_requirements()
        # req_2jets = "(bjet1_JetIdx >= 0)" # requires that we have 2 AK4 jets selected by hhbtag, prerequisite for resolved (if bjet1_JetIdx is there then bjet2_JetIdx is also there)
        reqs = DotDict()
        reqs.jet_cat_Res2b_Boosted_Res1b_noPNetFail = DotDict() # priority to res2b, for HPSTaus category
        reqs.jet_cat_Res2b_Boosted_Res1b_noPNetFail.resolved_2b = f"(bjet1_JetIdx>=0 && bjet2_JetIdx>=0 && ({bjets.req_2b}))" # res2b has priority
        reqs.jet_cat_Res2b_Boosted_Res1b_noPNetFail.boosted_bb = f"(!({reqs.jet_cat_Res2b_Boosted_Res1b_noPNetFail.resolved_2b}) && fatjet_JetIdx>=0 && ({bjets.boosted_pnet}))" # fatjet passing pnet & not res2b
        reqs.jet_cat_Res2b_Boosted_Res1b_noPNetFail.resolved_1b = f"(bjet1_JetIdx>=0 && bjet2_JetIdx>=0 && ({bjets.req_1b}) && !(fatjet_JetIdx>=0))" # 2 jets & exactly one b-tag (->orthogonal res2b) & no fatjet at all (orthogonalize boosted)

        reqs.jet_cat_Boosted_Res2b_Res1b_noPNetFail = DotDict() # priority to boosted, for boostedTaus category
        reqs.jet_cat_Boosted_Res2b_Res1b_noPNetFail.boosted_bb = f"(fatjet_JetIdx>=0 && ({bjets.boosted_pnet}))" # priority boosted
        reqs.jet_cat_Boosted_Res2b_Res1b_noPNetFail.resolved_2b = f"(fatjet_JetIdx<0 && bjet1_JetIdx>=0 && bjet2_JetIdx>=0 && ({bjets.req_2b}))"
        reqs.jet_cat_Boosted_Res2b_Res1b_noPNetFail.resolved_1b = f"(fatjet_JetIdx<0 && bjet1_JetIdx>=0 && bjet2_JetIdx>=0 && ({bjets.req_1b}))"

        # old code giving priority to boosted
            # reqs.resolved_1b = f"(isBoosted == 0 && bjet1_JetIdx>=0 && bjet2_JetIdx>=0 && ({bjets.req_1b}))"
            # reqs.resolved_2b = f"(isBoosted == 0 && bjet1_JetIdx>=0 && bjet2_JetIdx>=0 && ({bjets.req_2b}))"
            # # Following not needed since orthogonalization done at HHJets level
            # ## need to orthogonalize boosted to resolved. -> need isBoosted = 1 (ie there is an AK8 jet passing selection), and :
            # ## - either we have <2 AK4 jets passing the first selections (before hhbtag and btag, ie pt, PUid, deltaR) 
            # ## - or we have >= 2 AK4 jets but the 2 hhbtag-selected jets both fail the medium btag WP
            # ## note the order of evaluation, important to not access Jet collections with -1 index
            # reqs.boosted_bb = f"(isBoosted == 1) && fatjet_JetIdx>=0 && ({bjets.boosted_pnet})"
            # reqs.boosted = reqs.boosted_bb # for backwards compatibility

        # Taus categories
        reqs.HPSTau = "(isBoostedTau == false && pairType >= 0)"
        reqs.boostedTau = "(isBoostedTau == true && pairType >= 0)"

        # reqs.all_categories = f"(pairType >= 0 && (({reqs.boosted_bb}) || ({reqs.resolved_1b}) || ({reqs.resolved_2b})))" # ALl categories (for DNN training)
        return reqs

    def add_categories(self, **kwargs):
        """ NOT USED """
        reject_sel = ["pairType == -31415"]

        sel = DotDict()
        btag = kwargs.pop("btag", "Jet_btagDeepFlavB.at(bjet{}_JetIdx)")
        df = lambda i, op, wp: "{} {} {}".format(btag.format(i), op, self.btag_algo_wps[wp])
        sel["btag"] = DotDict(
            m_first=[df(1, ">", "medium")], # bjet 1 passes medium btag WP
            m_second=[df(2, ">", "medium")],
            m_any=[jrs(df(1, ">", "medium"), df(2, ">", "medium"), op="or")], # at least one of bjet 1 or 2 passes medium WP
            l=[df(1, ">", "loose"), df(2, "<", "loose")], # bjet1 passes loose, bjet 2 fails loose
            ll=[df(1, ">", "loose"), df(2, ">", "loose")], # both bjets pass loose
            m=[jrs(jrs(df(1, ">", "medium"), df(2, "<", "medium"), op="and"),
                jrs(df(1, "<", "medium"), df(2, ">", "medium"), op="and"), op="or")], # exactly one b jet passes medium
            mm=[df(1, ">", "medium"), df(2, ">", "medium")], # both bjets pass medium
            not_mm=[df(1, "<", "medium"), df(2, "<", "medium")], # both bjets fail medium
        )

        # If we use {{}} the name of the feature is replaced by the expression we define in the feature object (including syst in case)
        _excl_vbf_loose_nob = ["{{VBFjj_mass}} > 500", "abs({{VBFjj_deltaEta}}) > 3",
            "isVBFtrigger == 0"]
        _excl_vbf_loose = _excl_vbf_loose_nob + sel.btag.m_any
        _excl_non_vbf_loose = ["!" + jrs(_excl_vbf_loose, op="and")]

        _excl_vbf_tight_nob = ["{{vbfjet1_pt}} > 140", "{{vbfjet2_pt}} > 60", "{{VBFjj_mass}} > 800",
            "abs({{VBFjj_deltaEta}}) > 3", "isVBFtrigger == 1"]
        _excl_vbf_tight = _excl_vbf_tight_nob + sel.btag.m_any
        _excl_non_vbf_tight = ["!" + jrs(_excl_vbf_tight, op="and")]

        _excl_non_vbf = ["!" + jrs(jrs(_excl_vbf_loose, op="and"), jrs(_excl_vbf_tight, op="and"),
            op="or")]

        mass_ellipse_sel = ["(({{Htt_svfit_mass}} - 129.) * ({{Htt_svfit_mass}} - 129.)/ (53. * 53.)"
            " + ({{Hbb_mass}} - 169.) * ({{Hbb_mass}} - 169.) / (145. * 145.)) < 1"]
        mass_boost_sel = ["(({{Htt_svfit_mass}} - 128.) * ({{Htt_svfit_mass}} - 128.) / (60. * 60.)"
            " + ({{Hbb_mass}} - 159.) * ({{Hbb_mass}} - 159.) / (94. * 94.)) < 1"]
        sel["resolved_1b"] = DotDict({
            ch: (sel.btag.m + mass_ellipse_sel + ["isBoosted != 1"]
                + _excl_non_vbf_loose)
            for ch in self.channels.names()
        })
        sel["resolved_1b_combined"] = self.join_selection_channels(sel["resolved_1b"])
        sel["resolved_2b"] = DotDict({
            ch: (sel.btag.mm + mass_ellipse_sel + ["isBoosted != 1"]
                + _excl_non_vbf)
            for ch in self.channels.names()
        })
        sel["resolved_2b_combined"] = self.join_selection_channels(sel["resolved_2b"])
        sel["boosted"] = DotDict({
            ch: (sel.btag.ll + mass_boost_sel + ["isBoosted == 1"]
                + _excl_non_vbf)
            for ch in self.channels.names()
        })
        sel["boosted_combined"] = self.join_selection_channels(sel["boosted"])
        sel["vbf_loose"] = DotDict({
            ch: _excl_vbf_loose
            for ch in self.channels.names()
        })
        sel["vbf_loose_combined"] = self.join_selection_channels(sel.vbf_loose)
        sel["vbf_tight"] = DotDict(
            mutau=reject_sel,  # category not used, should always reject
            etau=reject_sel,  # category not used, should always reject
            tautau=_excl_vbf_tight + sel.btag.m_any,
        )
        sel["vbf_tight_combined"] = self.join_selection_channels(sel.vbf_tight)
        sel["vbf"] = self.combine_selections_per_channel(sel.vbf_tight, sel.vbf_loose)
        sel["vbf_combined"] = self.join_selection_channels(sel.vbf)

        goodtaus = ("("
            "Tau_idDeepTau2017v2p1VSjet>=1 && Tau_idDeepTau2017v2p1VSmu>=1 && Tau_idDeepTau2017v2p1VSe>=2 && " 
            "(Tau_idDecayModeNewDMs == 0 || Tau_idDecayModeNewDMs == 1 || Tau_idDecayModeNewDMs == 10 || Tau_idDecayModeNewDMs == 11) &&"
            "Tau_dz <= 0.2"
            ")"
        )
        base_HPS_emutau = (
            f"ROOT::VecOps::Any({goodtaus}) && (ROOT::VecOps::Any("
            "abs(Muon_eta)<=2.4 && Muon_pfRelIso04_all<=0.15 && Muon_dxy<=0.045&&Muon_dz<=0.2&&Muon_tightId"
            ") || ROOT::VecOps::Any("
            "Electron_pt>=18 && Electron_mvaIso_WP80 && Electron_dxy<=0.045 && Electron_dz<=0.2 && abs(Electron_eta)<=2.5"
            "))"
        )
        base_emu = (
            "(ROOT::VecOps::Any("
            "abs(Muon_eta)<=2.4 && Muon_pfRelIso04_all<=0.15 && Muon_dxy<=0.045&&Muon_dz<=0.2&&Muon_tightId"
            ") && ROOT::VecOps::Any("
            "Electron_pt>=18 && Electron_mvaIso_WP80 && Electron_dxy<=0.045 && Electron_dz<=0.2 && abs(Electron_eta)<=2.5"
            "))"
        )
        base_HPS = f"(({base_HPS_emutau}) || (Tau_dz[{goodtaus}].size()>=2) || ({base_emu}))"

        base_goodBoostedTaus = "boostedTau_pt>=30 && abs(boostedTau_eta)<=2.5 && (boostedTau_decayMode == 0 || boostedTau_decayMode == 1 || boostedTau_decayMode == 10 || boostedTau_decayMode == 11)"
        base_boostedTau_emutau = (
            f"ROOT::VecOps::Any({base_goodBoostedTaus}) && (ROOT::VecOps::Any("
            "Muon_pt > 10 && abs(Muon_eta)<=2.4 && Muon_dxy<=0.045&&Muon_dz<=0.2&&Muon_looseId"
            ") || ROOT::VecOps::Any("
            "Electron_pt>=25 && Electron_dxy<=0.045 && Electron_dz<=0.2 && abs(Electron_eta)<=2.5"
            "))"
        )
        # cut on MET depends on whether we use MET or METNoMu
        # MET_pt>=150&&
        base_boostedTaus = f"(({base_boostedTau_emutau}) || (boostedTau_pt[{base_goodBoostedTaus}].size()>=2))"

        categories = [
            Category("base", "base", selection=""),
            Category("base_noWeights", "no selection, no weights", selection="1"),
            Category("base_fixedGenWeight", "base with genWeight (fixed)", selection="1"),
            Category("base_oldGenWeight", "base with old genWeight (no fix)", selection="1"),
            Category("baseline", "Baseline", selection="pairType >= 0 && pairType <= 2 && ((bjet1_JetIdx>=0&&bjet2_JetIdx)||(fatjet_JetIdx>=0))"),
            Category("base_selection", "base",
                selection=f"({base_HPS}) || ({base_boostedTaus})", selection_HPS=f"({base_HPS})"),
            Category("base_selection_fully_boosted", "base",
                selection=f"({base_boostedTaus})&&ROOT::VecOps::Any(abs(FatJet_eta)<2.5)"),
            Category("base_selection_fatjet", "base",
                selection=f"{base_boostedTaus} && FatJet_pt.size()>0 && ROOT::VecOps::Any(FatJet_pt>180 && abs(FatJet_eta)<2.5)"),
            Category("base_selection_ttbarTagProbe", "base",
                selection=f"ROOT::VecOps::Any(abs(FatJet_eta)<2.5) &&  "
                "ROOT::VecOps::Any(Muon_pt > 50 && Muon_dxy<=0.05&&Muon_dz<=0.2&&Muon_looseId&&(Muon_pfRelIso04_all<=0.3||Muon_mvaTTH>=0.85) ) &&"
                f"ROOT::VecOps::Any(Jet_pt >=25 && abs(Jet_eta)<=2.5 && Jet_btagDeepFlavB>={self.btag_algo_wps.medium})"
            ),
            Category("baseline_ultraskim", "baseline", selection="pairType >= 0 && pairType <= 2 && ((bjet1_JetIdx>=0&&bjet2_JetIdx)||(fatjet_JetIdx>=0))"), # same as baseline

            Category("baseline_resolved_nobtag", "Baseline HPS no b-tag", # category for measurement of b-tag normalization factors 
                force_systematics=["jec_1", "jec_2", "jec_3", "jec_4", "jec_5", "jec_6", 
                                "jec_7", "jec_8", "jec_9", "jec_10", "jec_11"],
                pre_selection=f"(bjet1_JetIdx>=0 && bjet2_JetIdx>=0 && ({self.get_categories_requirements()['HPSTau']}))",
                selection=f"(bjet1_JetIdx>=0 && bjet2_JetIdx>=0 && ({self.get_categories_requirements()['HPSTau']}))"), # no selection on fatjet as that is nested in res2b, probably this is the best region, but no single choice
            
            # Category("baseline_sr", "baseline Signal region",
            #     selection="((pairType == 0) && (isOS == 1) && (dau2_idDeepTau2017v2p1VSjet >= {0})) || "
            #         "((pairType == 1) && (isOS == 1) && (dau2_idDeepTau2017v2p1VSjet >= {0})) || "
            #         "((pairType == 2) && (isOS == 1) && "
            #         "(dau2_idDeepTau2017v2p1VSjet >= {0}) && (dau2_idDeepTau2017v2p1VSjet >= {0})) "
            #         .format(self.deeptau.vsjet.Medium)),
            # Category("dum", "dummy category", selection="event == 220524669"),
            Category("dum", "dummy category", selection="event == 74472670"),
            Category("debug", "debug category", selection="luminosityBlock == 315421 && event == 315420434"),
            Category("mutau", "#mu#tau channel", selection="pairType == 0"),
            Category("etau", "e#tau channel", selection="pairType == 1"),
            Category("tautau", "#tau#tau channel", selection="pairType == 2"),
            # Category("resolved_1b", label="Resolved 1b category",
            #     selection=sel["resolved_1b_combined"]),
            # Category("resolved_2b", label="Resolved 2b category",
            #     selection=sel["resolved_2b_combined"]),
            # Category("boosted", label="Boosted category",
            #     selection=sel["boosted_combined"]),
            # Category("vbf_loose", label="VBF (loose) category",
            #     selection=sel["vbf_loose_combined"]),
            # Category("vbf_tight", label="VBF (tight) category",
            #     selection=sel["vbf_tight_combined"]),
            # Category("vbf", label="VBF category",
            #     selection=sel["vbf_combined"]),

            # Control region for boostedTaus, no jet requirements (only MET trigger + MET>180 + boostedTaus)
            # not useful for DNN since no jet
            Category("boostedTau_CR", "boostedTau CR", pre_selection="isBoostedTau && pairType >= 0 && MET_significance > 2 && (deltaPhi(MET_phi, (dau1_phi+dau2_phi)/2)<0.5)",
                      selection="isBoostedTau && pairType >= 0 && MET_significance > 2 && (deltaPhi(MET_phi, (dau1_phi+dau2_phi)/2)<0.5)"), # could add also a b-jet veto to reject ttbar using jet_btag_count_total

            Category("crossTrigger_debug", "crossTrigger phase space", selection="pairType == 0 ? dau1_pt <  26 : (pairType == 1 ? dau1_pt<33 : false)")
        ]

        categories.append(
        Category("ZZ_boosted_bb_boostedTau_loose", "boostedTau&boosted-bb loose selections (no Xbb tagging, no EC)",
                selection=jrs([
                    f"{self.get_categories_requirements()['boostedTau']}",
                    "jetCategory == 2 || jetCategory == -2", # boosted-bb
                    "pairType >= 0",
                    # "isOS == 1",
                ],
                op="and"),
                jet_category="boosted_bb",
                tau_category="boostedTau"
                )
        )

        return ObjectCollection(categories)
    
    def add_features(self):
        flat_ntuples = True # set to true to not use Jet_ collection but only bjet1/2_pt/... variables (for lightweight categorization)
        # important : for Categorization with --syetmatic  it is important that systematics are enabled here
        systematics_mode = "full" # HACK here
        if systematics_mode == "reduced":
            print("########## EVENT CHANGING SYSTS IN REDUCED MODE")
        elif systematics_mode != "full":
            print("DISABLEING EVENT CHANGING SYSTS !!!!!!!!!!!!!!!!!!!!!!")
        if systematics_mode in ["reduced", "full", "one_jec"]: # reduced systematics
            if systematics_mode == "reduced":
                self.jec_systs = ["jec_1"] # jec_2
            elif systematics_mode == "one_jec":
                self.jec_systs = ["jec"]
            elif systematics_mode == "full":
                self.jec_systs = ["jec_1", "jec_2", "jec_3", "jec_4", "jec_5", "jec_6", 
                                "jec_7", "jec_8", "jec_9", "jec_10", "jec_11"]
            if systematics_mode == "reduced":
                self.electron_systs = dict()
                self.lepton_systs_params =  dict(systematics=["tes"]) # you may need to add central="tes", 
                self.jec_systs = ["jec_1", "jec_2", "jec_4", "jec_6", "jec_7", "jec_9",  "jec_11"]
            elif systematics_mode == "test":
                self.electron_systs = dict()
                self.lepton_systs_params =  dict(systematics=["tes"]) # you may need to add central="tes", 
            else:
                self.electron_systs = dict(systematics=["ele_scale", "ele_resolution"])
                self.lepton_systs_params =  dict(systematics=["ele_scale", "ele_resolution", "tes"]) # you may need to add central="tes", 
            self.didau_systs_params = self.lepton_systs_params # for dau1 & dau2 at same time (+MET)

            self.jme_systs = ["jer"] + self.jec_systs
            self.jet_systs_params = dict(central="jer", systematics=self.jme_systs)
            self.tau_systs_params = dict(central="tes", systematics=["tes"])

            # met systs are special systematics to allow plotting of met variables without PrePlot crashing
            #self.met_systs = dict(central="met_tes_xycorr", systematics=list(map(lambda s:s.replace("_", "_MET_"), self.jec_systs)) + ["tes_MET", "met_unclustered_MET"]) 
            self.met_systs = dict(systematics=self.jec_systs+self.lepton_systs_params["systematics"]+["met_unclustered"]) #central="met_tes_electron_xycorr", 
            # removed the central= as it was too annoying

            self.all_systs = self.lepton_systs_params["systematics"] + ["met_unclustered"] + self.jme_systs
        elif systematics_mode == "no_systs": # no systs
            self.jec_systs = []
            self.jme_systs = []
            self.jet_systs_params = dict(central="jer", systematics=self.jme_systs)
            self.tau_systs_params = dict(central="tes", systematics=[])
            self.electron_systs = dict()
            self.lepton_systs_params =  dict(systematics=[]) # you may need to add central="tes", 
            self.didau_systs_params = self.lepton_systs_params # for dau1 & dau2 at same time

            self.met_systs = dict(systematics=[]) # central="met_tes_electron_xycorr", 

            self.all_systs = [] + self.jme_systs
        else:
            raise ValueError()
        
        self.btag_systs_nojec = ["CMS_btag_cferr1", "CMS_btag_cferr2", "CMS_btag_hf", "CMS_btag_hfstats1", "CMS_btag_hfstats2", "CMS_btag_lf", "CMS_btag_lfstats1", "CMS_btag_lfstats2"]

        # event weight systs only need to be included in the feature that is used in config.weights
        phi_binning = (20, -math.pi, math.pi)
        phi_binning_50 = (50, -math.pi, math.pi)
        features = [
            ########## Base objects features (for checking corrections)
            Feature("jet_pt", "Jet_pt", binning=(30, 0, 300),
                x_title=Label("jet p_{T} (no corrections)"),
                units="GeV", tags=["jet", "baseObjects"]),
            Feature("jet_pt_smeared", "Jet_pt", binning=(30, 0, 300),
                x_title=Label("jet p_{T} (smeared)"), **self.jet_systs_params,
                units="GeV", tags=["jet", "baseObjects"]),
            Feature("jet_eta", "Jet_eta", binning=(50, -5., 5.),
                x_title=Label("jet #eta (all jets)"),
                tags=["jet", "baseObjects"]),
            Feature("jet_phi", "Jet_phi", binning=phi_binning_50,
                x_title=Label("jet #phi (all jets)"),
                tags=["jet", "baseObjects"]),
            Feature("jet_mass", "Jet_mass", binning=(30, 0, 100),
                x_title=Label("jet mass (no corrections)"),
                units="GeV", tags=["jet", "baseObjects"]),
            Feature("jet_mass_smeared", "Jet_mass", binning=(30, 0, 100),
                x_title=Label("jet mass (smeared)"), **self.jet_systs_params,
                units="GeV", tags=["jet", "baseObjects"]),
            
            Feature("nJet", "nJet", binning=(20, 0, 20),
                x_title=Label("nJet"), tags=["jet"]),
            
            # For jet veto maps. jets_hem_preselection is a RVec<bool> computed in hemIssueRDF
            Feature("jet_eta_hem", "Jet_eta[jets_hem_preselection && ROOT::VecOps::abs(Jet_eta)<2.5 && Jet_pt>20]", binning=(50, -3., 3.),
                x_title=Label("jet #eta (all jets with ID)"),
                tags=["jet", "baseObjects"]),
            Feature("jet_phi_hem", "Jet_phi[jets_hem_preselection && ROOT::VecOps::abs(Jet_eta)<2.5 && Jet_pt>20]", binning=phi_binning_50,
                x_title=Label("jet #phi (all jets with ID)"),
                tags=["jet", "baseObjects"]),
            
            Feature("btagging", "Jet_btagDeepFlavB", binning=(30,0,1),
                x_title=Label("b-tagging score"), tags=["jet", "baseObjects"]),
            
            Feature("jet_btag_count_total", "jet_btag_count_total", binning=(10, 0, 10),
                x_title=Label("Nb of b-tagged AK4 jets (Medium WP) in the event (no other selections)"), tags=["jet", "baseObjects"]),
            Feature("jet_btagcand_count", "jet_btagcand_count", binning=(20, 0, 20),
                x_title=Label("Nb of AK4 jets passing base selections (no b-tag)"), tags=["jet", "baseObjects"]),

            # leptons
            Feature("electron_pt", "Electron_pt", binning=(30, 0, 300),
                x_title=Label("Electron p_{T} (ID+ISO SFs only)"),
                units="GeV", tags=["electron", "baseObjects"]),
            Feature("electron_pt_SS", "Electron_pt", binning=(30, 0, 300),
                x_title=Label("Electron p_{T} (scale&smearing)"),
                units="GeV", tags=["electron", "baseObjects"], **self.electron_systs),
            Feature("electron_eta", "Electron_eta", binning=(50, -3., 3.),
                x_title=Label("electron #eta (all electrons)"),
                tags=["electron", "baseObjects"]),
            Feature("electron_phi", "Electron_phi", binning=phi_binning_50,
                x_title=Label("electron #phi (all electrons)"),
                tags=["electron", "baseObjects"]),
            Feature("electron_mass", "Electron_mass", binning=(30, 0, 0.3),
                x_title=Label("electron mass (ID+ISO SFs only)"),
                units="GeV", tags=["electron", "baseObjects"]),
            Feature("electron_mass_SS", "Electron_mass", binning=(30, 0, 0.3),
                x_title=Label("electron mass (SFs&scale&smearing)"), **self.electron_systs,
                units="GeV", tags=["electron", "baseObjects"]),
            
            Feature("muon_pt", "Muon_pt", binning=(30, 0, 300),
                x_title=Label("Muon p_{T}"),
                units="GeV", tags=["muon", "baseObjects"]),
            Feature("muon_eta", "Muon_eta", binning=(50, -3., 3.),
                x_title=Label("muon #eta (all muons)"),
                tags=["muon", "baseObjects"]),
            Feature("muon_phi", "Muon_phi", binning=phi_binning_50,
                x_title=Label("muon #phi (all muons)"),
                tags=["muon", "baseObjects"]),
            Feature("muon_mass", "Muon_mass", binning=(30, 0, 0.2),
                x_title=Label("muon mass"),
                units="GeV", tags=["muon", "baseObjects"]),

            Feature("tau_pt", "Tau_pt", binning=(30, 0, 300),
                x_title=Label("Tau p_{T} (ID SFs only)"),
                units="GeV", tags=["tau", "baseObjects"]),
            Feature("tau_pt_tes", "Tau_pt", binning=(30, 0, 300),
                x_title=Label("Tau p_{T} (SFs&TES)"),
                units="GeV", tags=["tau", "baseObjects"], **self.tau_systs_params),
            Feature("tau_eta", "Tau_eta", binning=(50, -3., 3.),
                x_title=Label("tau #eta (all taus)"),
                tags=["tau", "baseObjects"]),
            Feature("tau_phi", "Tau_phi", binning=phi_binning_50,
                x_title=Label("tau #phi (all taus)"),
                tags=["tau", "baseObjects"]),
            Feature("tau_mass", "Tau_mass", binning=(30, 0, 2.),
                x_title=Label("tau mass (ID SFs only)"),
                units="GeV", tags=["tau", "baseObjects"]),
            Feature("tau_mass_tes", "Tau_mass", binning=(30, 0, 2.),
                x_title=Label("tau mass (SFs&TES)"), **self.tau_systs_params,
                units="GeV", tags=["tau", "baseObjects"]),
            
            # TODO boostedTau features ?

            # bjet features
            Feature("bjet1_pt", "bjet1_pt" if flat_ntuples else "Jet_pt.at(bjet1_JetIdx)", binning=(20, 20, 220),
                x_title=Label("b_{1} p_{T}"), selection="bjet1_JetIdx>=0",
                units="GeV", tags=["base"],
                **self.jet_systs_params),
            Feature("bjet1_pt_high", "bjet1_pt" if flat_ntuples else "Jet_pt.at(bjet1_JetIdx)", binning=(30, 20, 500),
                x_title=Label("b_{1} p_{T}"), selection="bjet1_JetIdx>=0",
                units="GeV", tags=["base"],
                **self.jet_systs_params),
            Feature("bjet1_eta", "bjet1_eta" if flat_ntuples else "Jet_eta.at(bjet1_JetIdx)", binning=(20, -3., 3.),
                x_title=Label("b_{1} #eta"), selection="bjet1_JetIdx>=0", tags=["base"]),
            Feature("bjet1_phi", "bjet1_phi" if flat_ntuples else "Jet_phi.at(bjet1_JetIdx)", binning=phi_binning,
                x_title=Label("b_{1} #phi"), selection="bjet1_JetIdx>=0", tags=["base"]),
            Feature("bjet1_mass", "bjet1_mass" if flat_ntuples else "Jet_mass.at(bjet1_JetIdx)", binning=(20, 0, 60),
                x_title=Label("b_{1} m"), selection="bjet1_JetIdx>=0",
                units="GeV", tags=["base"],
                **self.jet_systs_params),
            Feature("bjet1_btagScore", "bjet1_btagDeepFlavB" if flat_ntuples else "Jet_btagDeepFlavB.at(bjet1_JetIdx)", binning=(30,0,1),
                x_title=Label("b-tagging score of b-jet 1"), selection="bjet1_JetIdx>=0", tags=["base"]),
            Feature("bjet2_pt", "bjet2_pt" if flat_ntuples else "Jet_pt.at(bjet2_JetIdx)", binning=(20, 20, 220),
                x_title=Label("b_{2} p_{T}"),
                units="GeV", tags=["base"], selection="bjet2_JetIdx>=0",
                **self.jet_systs_params),
            Feature("bjet2_pt_high", "bjet2_pt" if flat_ntuples else "Jet_pt.at(bjet2_JetIdx)", binning=(30, 20, 500),
                x_title=Label("b_{2} p_{T}"),
                units="GeV", tags=["base"], selection="bjet2_JetIdx>=0",
                **self.jet_systs_params),
            Feature("bjet2_eta", "bjet2_eta" if flat_ntuples else "Jet_eta.at(bjet2_JetIdx)", binning=(20, -3., 3.),
                x_title=Label("b_{2} #eta"), selection="bjet2_JetIdx>=0", tags=["base"]),
            Feature("bjet2_phi", "bjet2_phi" if flat_ntuples else "Jet_phi.at(bjet2_JetIdx)", binning=phi_binning,
                x_title=Label("b_{2} #phi"), selection="bjet2_JetIdx>=0", tags=["base"]),
            Feature("bjet2_mass", "bjet2_mass" if flat_ntuples else "Jet_mass.at(bjet2_JetIdx)", binning=(20, 0, 60),
                x_title=Label("b_{2} m"), selection="bjet2_JetIdx>=0",
                units="GeV", tags=["base"],
                **self.jet_systs_params),
            Feature("bjet2_btagScore", "bjet2_btagDeepFlavB" if flat_ntuples else "Jet_btagDeepFlavB.at(bjet2_JetIdx)", binning=(30,0,1),
                x_title=Label("b-tagging score of b-jet 2"), selection="bjet2_JetIdx>=0", tags=["base"]),

            Feature("bjet_difpt", "abs({{bjet1_pt}} - {{bjet2_pt}})", binning=(10, 50, 150),
                x_title=Label("bb #Delta p_t"), selection="bjet1_JetIdx>=0 && bjet2_JetIdx>=0",
                units="GeV", # TODO add tags here
                **self.jet_systs_params),
            
            # fatjet features
            Feature("fatjet_pt", "fatjet_pt" if flat_ntuples else "FatJet_pt.at(fatjet_JetIdx)", binning=(20, 200, 500),
                x_title=Label("FatJet p_{T}"), selection="fatjet_JetIdx>=0",
                units="GeV", tags=["base"],
                **self.jet_systs_params),
            Feature("fatjet_pt_high", "fatjet_pt" if flat_ntuples else "FatJet_pt.at(fatjet_JetIdx)", binning=(20, 200, 3000),
                x_title=Label("FatJet p_{T}"), selection="fatjet_JetIdx>=0",
                units="GeV", tags=["base"],
                **self.jet_systs_params),
            Feature("fatjet_eta", "fatjet_eta" if flat_ntuples else "FatJet_eta.at(fatjet_JetIdx)", binning=(20, -3.2, 3.2),
                x_title=Label("FatJet #eta"), selection="fatjet_JetIdx>=0", tags=["base"]),
            Feature("fatjet_phi", "fatjet_phi" if flat_ntuples else "FatJet_phi.at(fatjet_JetIdx)", binning=phi_binning,
                x_title=Label("FatJet #phi"), selection="fatjet_JetIdx>=0", tags=["base"]),
            Feature("fatjet_mass", "fatjet_mass" if flat_ntuples else "FatJet_mass.at(fatjet_JetIdx)", binning=(20, 0, 200),
                x_title=Label("FatJet m"), selection="fatjet_JetIdx>=0",
                units="GeV", tags=["base"],
                **self.jet_systs_params),
            Feature("fatjet_msoftdrop", "fatjet_msoftdrop" if flat_ntuples else "FatJet_msoftdrop.at(fatjet_JetIdx)", binning=(20, 0, 200),
                x_title=Label("FatJet SoftDrop mass"), selection="fatjet_JetIdx>=0",
                units="GeV", tags=["base"],
                ), # TODO softdrop systematics ??
            Feature("fatjet_pnet_XbbVsQCD", "fatjet_particleNetLegacy_Xbb/(fatjet_particleNetLegacy_Xbb+fatjet_particleNetLegacy_QCD)" if flat_ntuples else "FatJet_particleNetLegacy_Xbb.at(fatjet_JetIdx)/(FatJet_particleNetLegacy_Xbb.at(fatjet_JetIdx)+FatJet_particleNetLegacy_QCD.at(fatjet_JetIdx))", binning=(40, 0, 1),
                x_title=Label("FatJet ParticleNet XbbVsQCD"), selection="fatjet_JetIdx>=0",
                tags=["base"],
                ),
            Feature("fatjet_pnet_XbbVsQCD_near1", "fatjet_particleNetLegacy_Xbb/(fatjet_particleNetLegacy_Xbb+fatjet_particleNetLegacy_QCD)" if flat_ntuples else "FatJet_particleNetLegacy_Xbb.at(fatjet_JetIdx)/(FatJet_particleNetLegacy_Xbb.at(fatjet_JetIdx)+FatJet_particleNetLegacy_QCD.at(fatjet_JetIdx))", binning=(40, self.boosted_bb_tagging_wp, 1),
                x_title=Label("FatJet ParticleNet XbbVsQCD"), selection="fatjet_JetIdx>=0",
                tags=["base"],
                ),

            # jets features
            # Feature("ctjet1_pt", "Jet_pt.at(ctjet_indexes.at(0))", binning=(10, 50, 150),
            #     x_title=Label("add. central jet 1 p_{t}"),
            #     units="GeV", tags=["extra"],
            #     selection="ctjet_indexes.size() > 0",
            #     **self.jet_systs_params),
            # Feature("ctjet1_eta", "Jet_eta.at(ctjet_indexes.at(0))", binning=(20, -5., 5.),
            #     x_title=Label("add. central jet 1 #eta"), tags=["extra"],
            #     selection="ctjet_indexes.size() > 0"),
            # Feature("ctjet1_phi", "Jet_phi.at(ctjet_indexes.at(0))", binning=phi_binning,
            #     x_title=Label("add. central jet 1 #phi"), tags=["extra"],
            #     selection="ctjet_indexes.size() > 0"),
            # Feature("ctjet1_mass", "Jet_mass.at(ctjet_indexes.at(0))", binning=(10, 50, 150),
            #     x_title=Label("add. central jet 1 m"),
            #     units="GeV", tags=["extra"],
            #     selection="ctjet_indexes.size() > 0",
            #     **self.jet_systs_params),
            # Feature("fwjet1_pt", "Jet_pt.at(fwjet_indexes.at(0))", binning=(10, 50, 150),
            #     x_title=Label("add. forward jet 1 p_t"),
            #     units="GeV", tags=["extra"],
            #     selection="fwjet_indexes.size() > 0",
            #     **self.jet_systs_params),
            # Feature("fwjet1_eta", "Jet_eta.at(fwjet_indexes.at(0))", binning=(20, -5., 5.),
            #     x_title=Label("add. forward jet 1 #eta"), tags=["extra"],
            #     selection="fwjet_indexes.size() > 0"),
            # Feature("fwjet1_phi", "Jet_phi.at(fwjet_indexes.at(0))", binning=phi_binning,
            #     x_title=Label("add. forward jet 1  #phi"), tags=["extra"],
            #     selection="fwjet_indexes.size() > 0"),
            # Feature("fwjet1_mass", "Jet_mass.at(fwjet_indexes.at(0))", binning=(10, 50, 150),
            #     x_title=Label("add. forward jet 1  m"),
            #     units="GeV", tags=["extra"],
            #     selection="fwjet_indexes.size() > 0",
            #     **self.jet_systs_params),
        ]
        def get_x_title_lambda_lepton(variable_label):
            """ variable_label can be for ex p_{T} """
            def get_x_title_lambda(region, **kwargs):
                if region:
                    if "mutau" in region.name: return Label("muon " + variable_label)
                    elif "etau" in region.name: return Label("electron " + variable_label)
                return Label("#tau_{1} " + variable_label)
            return get_x_title_lambda
        features.extend([
            # lepton features
            Feature("lep1_pt", "dau1_pt", binning=(20, 20, 220),
                get_x_title=get_x_title_lambda_lepton("p_{T}"),
                units="GeV", tags=["base"],
                **self.lepton_systs_params),
            Feature("lep1_pt_high", "dau1_pt", binning=(30, 20, 500),
                get_x_title=get_x_title_lambda_lepton("p_{T}"),
                units="GeV", tags=["base"],
                **self.lepton_systs_params),
            Feature("lep1_eta", "dau1_eta", binning=(20, -2.5, 2.5),
                get_x_title=get_x_title_lambda_lepton("#eta"),
                tags=["base"]),
            Feature("lep1_phi", "dau1_phi", binning=phi_binning,
                get_x_title=get_x_title_lambda_lepton("#phi"),
                tags=["base"]),
            Feature("lep1_mass", "dau1_mass", binning=(30, -0.5, 3),
                get_x_title=get_x_title_lambda_lepton("mass"),
                units="GeV", tags=["base"],
                **self.lepton_systs_params),
            Feature("lep1_idDeepTauVSjet", "dau1_idDeepTau2017v2p1VSjet", binning=(11, 0, 10),
                x_title=Label("#tau_{1} DeepTau2017v2p1VSjet (tautau HPS)"), selection="!isBoostedTau && pairType == 2",
                tags=["base"]),
            Feature("lep1_rawIdDeepTauVSjet", "dau1_rawIdDeepTauVSjet", binning=(50, 0, 1),
                x_title=Label("#tau_{1} raw DeepTau2017v2p1VSjet (tautau HPS)"), selection="!isBoostedTau && pairType == 2",
                tags=["base"]),
            Feature("lep1_idDeepTauVSe", "dau1_idDeepTau2017v2p1VSe", binning=(11, 0, 10),
                x_title=Label("#tau_{1} DeepTau2017v2p1VSe (tautau HPS)"), selection="!isBoostedTau && pairType == 2",
                tags=["base"]),
            Feature("lep1_decayMode", "dau1_decayMode", binning=(13, 0, 12),
                x_title=Label("#tau_{1} decay mode"), selection="pairType == 2",
                tags=["base"]),
            *( # features only for boostedTaus
            (Feature("lep1_rawIdDeepBoostedTauVSjet", "dau1_rawIdDeepTauVSjet", binning=(50, 0, 1),
                x_title=Label("#tau_{1} raw DeepBoostedTau VSjet (di-boostedTau)"), selection="isBoostedTau && pairType == 2",
                tags=["base"]),
            Feature("lep1_rawIdDeepBoostedTauVSjet_nearOne", "dau1_rawIdDeepTauVSjet", binning=(80, self.deepboostedtau.vsjet.LooseWisc, 1),
                x_title=Label("#tau_{1} raw DeepBoostedTau VSjet (di-boostedTau)"), selection="isBoostedTau && pairType == 2",
                tags=["base"]),
            Feature("lep1_rawAntiEle2018", "boostedTau_rawAntiEle2018[dau1_idx]", binning=(50, -1, 1),
                x_title=Label("#tau_{1} raw AntiEle2018 score (di-boostedTau)"), selection="isBoostedTau && pairType == 2",
                tags=["study"]),
            Feature("lep1_idAntiMu", "boostedTau_idAntiMu[dau1_idx]", binning=(3, 0, 3),
                x_title=Label("#tau_{1} anti-muon discriminator (1=loose, 2=tight) (di-boostedTau)"), selection="isBoostedTau && pairType == 2",
                tags=["study"])
            )
            if self.useBoostedTaus else ()
            ),
            Feature("lep2_pt", "dau2_pt", binning=(20, 20, 220),
                x_title=Label("#tau_{2} p_{T}"),
                units="GeV", tags=["base"],
                **self.lepton_systs_params),
            Feature("lep2_pt_high", "dau2_pt", binning=(30, 20, 500),
                x_title=Label("#tau_{2} p_{T}"),
                units="GeV", tags=["base"],
                **self.lepton_systs_params),
            Feature("lep2_eta", "dau2_eta", binning=(20, -2.5, 2.5),
                x_title=Label("#tau_{2} #eta"), tags=["base"]),
            Feature("lep2_phi", "dau2_phi", binning=phi_binning,
                x_title=Label("#tau_{2} #phi"), tags=["base"]),
            Feature("lep2_mass", "dau2_mass", binning=(30, -0.5, 3),
                x_title=Label("#tau_{2} m"),
                units="GeV", tags=["base"],
                **self.lepton_systs_params),
            Feature("lep2_idDeepTauVSjet", "dau2_idDeepTau2017v2p1VSjet", binning=(11, 0, 10),
                x_title=Label("#tau_{2} DeepTau2017v2p1VSjet (HPS taus)"), selection="!isBoostedTau",
                tags=["base"]),
            Feature("lep2_rawIdDeepTauVSjet", "dau2_rawIdDeepTauVSjet", binning=(50, 0, 1),
                x_title=Label("#tau_{2} raw DeepTau2017v2p1VSjet (HPS taus)"), selection="!isBoostedTau",
                tags=["base"]),
            Feature("lep2_idDeepTauVSe", "dau2_idDeepTau2017v2p1VSe", binning=(11, 0, 10),
                x_title=Label("#tau_{2} DeepTau2017v2p1VSe (HPS taus)"), selection="!isBoostedTau",
                tags=["base"]),
            Feature("lep2_decayMode", "dau2_decayMode", binning=(13, 0, 12),
                x_title=Label("#tau_{2} decay mode"),
                tags=["base"]),
            *( # features only for boostedTaus
            (Feature("lep2_rawIdDeepBoostedTauVSjet", "dau2_rawIdDeepTauVSjet", binning=(50, 0, 1),
                x_title=Label("#tau_{2} raw DeepBoostedTau VSjet (boostedTaus)"), selection="isBoostedTau",
                tags=["base"]),
            Feature("lep2_rawIdDeepBoostedTauVSjet_nearOne", "dau2_rawIdDeepTauVSjet", binning=(80, self.deepboostedtau.vsjet.LooseWisc, 1),
                x_title=Label("#tau_{2} raw DeepBoostedTau VSjet (boostedTaus)"), selection="isBoostedTau",
                tags=["base"]),
            Feature("lep2_rawAntiEle2018", "boostedTau_rawAntiEle2018[dau2_idx]", binning=(50, -1, 1),
                x_title=Label("#tau_{2} raw AntiEle2018 score (boostedTaus)"), selection="isBoostedTau",
                tags=["study"]),
            Feature("lep2_idAntiMu", "boostedTau_idAntiMu[dau2_idx]", binning=(3, 0, 3),
                x_title=Label("#tau_{2} anti-muon discriminator (1=loose, 2=tight) (boostedTaus)"), selection="isBoostedTau",
                tags=["study"])
            ) if self.useBoostedTaus else ()
            ),
            Feature("dR_tautau", "deltaR(dau1_eta, dau1_phi, dau2_eta, dau2_phi)" # from cmssw/DataFormats/Math/interface/deltaR.h, imported in cmt.base_tasks.base
                    #"sqrt((dau1_eta - dau2_eta)*(dau1_eta - dau2_eta) "
                #" + (dau1_phi - dau2_phi)*(dau1_phi - dau2_phi))"
                ,
                binning=(50, 0, 6),
                x_title=Label("#Delta R (#tau_{1}, #tau_{2})"), tags=["base"]),
            Feature("dR_tautau_low", "deltaR(dau1_eta, dau1_phi, dau2_eta, dau2_phi)", 
                binning=(50, 0, 0.8), # max deltaR for boostedTaus is 0.8 (0.7 for etau)
                x_title=Label("#Delta R (#tau_{1}, #tau_{2})"), tags=["base"]),
        ])
        # MET (not all of the features are usually computed, might need to add metShifterRDF to modulesrdf.yaml)
        # NB : on data there is no propagation of tau & electron scales but there is XY corrections !
        for binning, suffix in (((20, 0, 200), ""), ((30, 150, 800), "_highRange")):
            features.extend([
            Feature(f"met_pt{suffix}_raw", "MET_pt", binning=binning,
                x_title=Label("MET p_{T} (no smearing, no XY)"),
                units="GeV", tags=["base", "met"],
                central="",
                ),          
            Feature(f"met_pt{suffix}_corr", "MET_tes_electron_xycorr_pt", expression_data="MET_xycorr_pt", binning=binning,
                x_title=Label("MET p_{T} (TES, XY-corr)"),
                units="GeV", tags=["base", "met"],
                **self.met_systs),
            # here : could add MET smeared&noXY, and nosmear&XY
            ])
            
        features += [
            Feature("metNoMu_pt_raw", "METNoMu_pt", x_title=Label("METNoMu p_{T} (no corrections)"),
                binning=(30, 150, 800), units="GeV", tags=["met"]),
            Feature("metNoMu_pt_corr", "METNoMu_tes_electron_xycorr_pt", expression_data="METNoMu_xycorr_pt", x_title=Label("METNoMu p_{T} (TES, XY-corr)"),
                binning=(30, 150, 800), units="GeV", tags=["met"]),

            # Feature("metNoMu_KLUB_pt_raw", "METNoMu_KLUB_pt", x_title=Label("METNoMu p_{T} (no corrections)"),
            #     binning=(30, 150, 800), units="GeV", tags=["met"]),
            Feature("metNoMu_KLUB_pt_corr", "METNoMu_KLUB_tes_electron_xycorr_pt", expression_data="METNoMu_KLUB_xycorr_pt", x_title=Label("METNoMu p_{T} (TES, XY-corr)"),
                binning=(30, 150, 800), units="GeV", tags=["met"]),

            Feature("met_phi_raw", "MET_phi", binning=phi_binning,
                x_title=Label("MET #phi (no smearing, no XY)"),
                units="GeV", tags=["base"],
                central="",
                ),
            Feature("met_phi_corr", "MET_tes_electron_xycorr_phi", expression_data="MET_xycorr_phi", binning=(20, -3.2, 3.2),
                x_title=Label("MET #phi (TES, XY-corr)"), tags=["base", "met"],
                **self.met_systs),

            Feature("pairType", "pairType", binning=(5, -1, 3), 
                x_title=Label("pairType"), tags=["pairTypes"]),
            Feature("pairType_HPSTaus", "pairType_HPSTaus", binning=(5, -1, 3), 
                x_title=Label("pairType HPS taus"), tags=["pairTypes"]),
            Feature("pairType_boostedTaus", "pairType_boostedTaus", binning=(5, -1, 3), 
                x_title=Label("pairType boostedTaus"), tags=["pairTypes"]),
            
            Feature("hasBoosted", "fatjet_JetIdx>=0", binning=(2, 0, 2), 
                x_title=Label("Has AK8 candidate (no PNet cut)"), tags=["pairTypes"]),
            Feature("isBoostedTau", "isBoostedTau", binning=(2, 0, 2), 
                x_title=Label("is boostedTau"), tags=["pairTypes"]),
            
            Feature("dR_dau1_bjet1", "deltaR(dau1_eta, dau1_phi, bjet1_eta, bjet1_phi)", binning=(50, 0, 6),
                x_title=Label("#Delta R (#tau_{1}, b_{1})"), tags=["angular"]), # TODO change this to base ?
            Feature("dR_dau1_bjet2", "deltaR(dau1_eta, dau1_phi, bjet2_eta, bjet2_phi)", binning=(50, 0, 6),
                x_title=Label("#Delta R (#tau_{1}, b_{2})"), tags=["angular"]),
            Feature("dR_dau2_bjet1", "deltaR(dau2_eta, dau2_phi, bjet1_eta, bjet1_phi)", binning=(50, 0, 6),
                x_title=Label("#Delta R (#tau_{2}, b_{1})"), tags=["angular"]),
            Feature("dR_dau2_bjet2", "deltaR(dau2_eta, dau2_phi, bjet2_eta, bjet2_phi)", binning=(50, 0, 6),
                x_title=Label("#Delta R (#tau_{2}, b_{2})"), tags=["angular"]),
            Feature("min_dR_dau_bjet", "std::min({deltaR(dau1_eta, dau1_phi, bjet1_eta, bjet1_phi), deltaR(dau1_eta, dau1_phi, bjet2_eta, bjet2_phi), deltaR(dau2_eta, dau2_phi, bjet1_eta, bjet1_phi), deltaR(dau2_eta, dau2_phi, bjet2_eta, bjet2_phi)})",
                binning=(50, 0, 6), x_title=Label("Minimum #Delta R (any #tau, any b)"), tags=["angular"]),

            # The H/Z dependent features have been moved to base_config_ZZ/ZH/ZbbHtt/ZttHbb 

            # DNN features FullFeatSet: no systematics since the DNN cannot hadle them and we don't want to save theme for plotting
            Feature("zz_kinfit_chi2", "hh_kinfit_chi2", binning=(30, 0, 50),
                x_title=Label("ZZ #chi^{2} (Kin. Fit)"), tags=["dnnInput"],
                selection="bjet2_JetIdx>=0",
                systematics=[]),
            Feature("zz_kinfit_m", "hh_kinfit_m", binning=(50, 0, 1000),
                x_title=Label("ZZ mass (Kin. Fit)"), units="GeV", tags=["dnnInput"],
                selection="bjet2_JetIdx>=0",
                systematics=[]),
            Feature("sv_mass", "sv_mass", binning=(20, 30, 230),
                x_title=Label("Z(#tau^{+}#tau^{-}) mass (SVFit)"), units="GeV", tags=["dnnInput"],
                systematics=[]),
            Feature("dR_l1_l2_x_sv_pT", "dR_l1_l2_x_sv_pT", binning=(30, 0, 400), 
                x_title=Label("#DeltaR (l_{1}, l_{2}) #times p_{T} (Z_{#tau#tau}^{SVFit})"), tags=["dnnInput"],
                systematics=[]),
            Feature("l1_mt", "l_1_mt", binning=(25, 0, 200), 
                x_title=Label("m_{T} (l_{1})"), units="GeV", tags=["dnnInput"],
                systematics=[]),
            Feature("l_2_pT", "l_2_pT", binning=(25, 50, 150),
                x_title=Label("#tau_{2} p_{t}"), units="GeV", tags=["dnnInput"],
                systematics=[]),
            Feature("dR_l1_l2", "dR_l1_l2", binning=(50, 0, 5), 
                x_title=Label("#DeltaR (l_{1}, l_{2})"), tags=["dnnInput"],
                systematics=[]),
            Feature("dphi_sv_met", "dphi_sv_met", binning=(30, 0, 3.14), 
                x_title=Label("#Delta#phi (Z_{#tau#tau}^{SVFit}, MET)"), tags=["dnnInput"],
                systematics=[]),
            Feature("z_bb_mass", "h_bb_mass", binning=(35, 0, 350),
                x_title=Label("Z(b#bar{b}) mass"), units="GeV", tags=["dnnInput"],
                systematics=[]),
            Feature("b_2_hhbtag", "b_2_hhbtag", binning=(50, 0, 1), 
                x_title=Label("ZZbtag bJet_{2}"), tags=["dnnInput"],
                systematics=[]),
            Feature("diZ_mass_sv", "diH_mass_sv", binning=(50, 0, 1000),
                x_title=Label("ZZ_{bb#tau#tau}^{SVFit}"), units="GeV", tags=["dnnInput"],
                systematics=[]),
            Feature("dphi_zbb_sv", "dphi_hbb_sv", binning=(30, 0, 3.14), 
                x_title=Label("#Delta#phi (Z_{bb}, Z_{#tau#tau}^{SVFit})"), tags=["dnnInput"],
                systematics=[]),
            Feature("z_bb_pT", "h_bb_pT", binning=(10, 50, 150),
                x_title=Label("Z(b#bar{b}) p_{T}"), units="GeV", tags=["dnnInput"],
                systematics=[]),
            Feature("dR_l1_l2_boosted_ztt_met", "dR_l1_l2_boosted_htt_met", binning=(50, 0, 5), 
                x_title=Label("#DeltaR (l_{1}, l_{2}) Boost(Z_{#tau#tau}+MET)"), tags=["dnnInput"],
                systematics=[]),
            Feature("l_1_pT", "l_1_pT", binning=(25, 50, 150),
                x_title=Label("#tau_{1} p_{T}"), units="GeV", tags=["dnnInput"],
                systematics=[]),
            Feature("b_1_pT", "b_1_pT", binning=(20, 40, 200),
                x_title=Label("b_{1} p_{T}"), units="GeV", tags=["dnnInput"],
                systematics=[]),
            Feature("phi", "phi", binning=(30, 0, 3.14), 
                x_title=Label("#Phi"), tags=["dnnInput"],
                systematics=[]),
            Feature("costheta_l2_zttmet", "costheta_l2_httmet", binning=(20, 0, 1), 
                x_title=Label("cos#Theta"), tags=["dnnInput"],
                systematics=[]),
            Feature("b_1_cvsb", "b_1_cvsb", binning=(4, 0, 4), 
                x_title=Label("CvsB (bJet_{1})"), tags=["dnnInput"],
                systematics=[]),
            Feature("b_1_cvsl", "b_1_cvsl", binning=(4, 0, 4), 
                x_title=Label("CvsL (bJet_{1})"), tags=["dnnInput"],
                systematics=[]),
            Feature("boosted", "jetCategory ==2 || jetCategory == -2", binning=(2, 0, 2), 
                x_title=Label("isBoosted"), tags=["dnnInput"]),
            # Feature("is_vbf", "is_vbf", binning=(2, 0, 2), 
            #     x_title=Label("isVBF"), tags=["dnnInput"]),
            Feature("jet_1_quality", "jet_1_quality", binning=(6, 0, 6), 
                x_title=Label("Quality (bJet_{1})"), tags=["dnnInput"]),
            Feature("jet_2_quality", "jet_2_quality", binning=(6, 0, 6), 
                x_title=Label("Quality (bJet_{2})"), tags=["dnnInput"]),
            
            # dnn_ZZbbtt_kl_1 was moved in base_config_ZZ.py
            # Feature("dnn_hhbbtt_kl_1", "dnn_hhbbtt_kl_1", binning=(10, 0, 1),
            #     x_title=Label("DNN HH")),

            # VBFjet features
            # Feature("vbfjet1_pt", "Jet_pt.at(VBFjet1_JetIdx)", binning=(10, 50, 150),
            #     x_title=Label("VBFjet1 p_{t}"),
            #     units="GeV",
            #     central="jet_smearing",
            #     systematics=self.jme_systs),
            # Feature("vbfjet1_eta", "Jet_eta.at(VBFjet1_JetIdx)", binning=(20, -5., 5.),
            #     x_title=Label("VBFjet1 #eta")),
            # Feature("vbfjet1_phi", "Jet_phi.at(VBFjet1_JetIdx)", binning=(20, -3.2, 3.2),
            #     x_title=Label("VBFjet1 #phi")),
            # Feature("vbfjet1_mass", "Jet_mass.at(VBFjet1_JetIdx)", binning=(10, 50, 150),
            #     x_title=Label("VBFjet1 m"),
            #     units="GeV",
            #     central="jet_smearing",
            #     systematics=self.jme_systs),
            # Feature("vbfjet2_pt", "Jet_pt.at(VBFjet2_JetIdx)", binning=(10, 50, 150),
            #     x_title=Label("VBFjet2 p_t"),
            #     units="GeV",
            #     central="jet_smearing",
            #     systematics=self.jme_systs),
            # Feature("vbfjet2_eta", "Jet_eta.at(VBFjet2_JetIdx)", binning=(20, -5., 5.),
            #     x_title=Label("VBFjet2 #eta")),
            # Feature("vbfjet2_phi", "Jet_phi.at(VBFjet2_JetIdx)", binning=(20, -3.2, 3.2),
            #     x_title=Label("VBFjet2 #phi")),
            # Feature("vbfjet2_mass", "Jet_mass.at(VBFjet2_JetIdx)", binning=(10, 50, 150),
            #     x_title=Label("VBFjet2 m"),
            #     units="GeV",
            #     central="jet_smearing",
            #     systematics=self.jme_systs),

            # VBFjj
            # Feature("VBFjj_mass", "VBFjj_mass", binning=(40, 0, 1000),
            #     x_title=Label("VBFjj mass"),
            #     units="GeV",
            #     central="jet_smearing",
            #     systematics=self.jme_systs),
            # Feature("VBFjj_deltaEta", "VBFjj_deltaEta", binning=(40, -8, 8),
            #     x_title=Label("#Delta#eta(VBFjj)"))
            # Feature("VBFjj_deltaPhi", "VBFjj_deltaPhi", binning=(40, -6.4, 6.4),
            #     x_title=Label("#Delta#phi(VBFjj)")),

            ####### Weights
            Feature("genWeight", "genWeight", binning=(50, 0, 2),
                x_title=Label("genWeight"), tags=["weights"], noData=True),
            Feature("genWeightFixed", "genWeightFixed", binning=(50, 0, 2),
                x_title=Label("genWeightFixed"), tags=["weights"], noData=True), # genWeight eventually modified to fix Madgraph LO bug
            Feature("DYstitchWeight_log", "DYstitchWeight == 0 ? -19.9 : std::log10(DYstitchWeight)", binning=(100, -20, 0),
                x_title=Label("log10(DY stitching weight), 0 maps to -20"), tags=["weights"], noData=True),
            Feature("puWeight", "puWeight", binning=(30, 0.5, 1.5),
                x_title=Label("puWeight"), noData=True,
                systematics=["pu"], tags=["weights"]),
            # Feature("prescaleWeight", "prescaleWeight", binning=(20, 0, 2),
            #     x_title=Label("prescaleWeight")),
            Feature("trigSF", "trigSF", binning=(30, 0.5, 1.5),
                x_title=Label("trigSF"), tags=["base", "weights"], noData=True,
                systematics=["trigSFele", "trigSFmu", "trigSFDM0", "trigSFDM1", "trigSFDM10", "trigSFDM11", "trigSFmet"]), 
            Feature("trigSF_KLUB_MET", "trigSF_KLUB_MET", binning=(30, 0.5, 1.5), # hack to fix the MET trig SF
                x_title=Label("trigSF MET"), tags=["base", "weights"], noData=True,
                systematics=["trigSFmet"]), 
            Feature("L1PreFiringWeight", "L1PreFiringWeight", binning=(30, 0.5, 1.5),
                x_title=Label("L1PreFiringWeight"), tags=["weights"], noData=True,
                central="prefiring_central",
                systematics=["prefiring"]),
            Feature("PUjetID_SF", "PUjetID_SF", binning=(30, 0.5, 1.5),
                x_title=Label("PUjetID_SF"), tags=["weights"], noData=True,
                systematics=["PUjetID"]),
            Feature("idAndIsoAndFakeSF", "idAndIsoAndFakeSF", binning=(30, 0, 2),
                x_title=Label("idAndIsoAndFakeSF"), tags=["base", "weights"], noData=True,
                systematics=["deepTau_stat_highpT_bin1", "deepTau_stat_highpT_bin2", "deepTau_syst_highpT", "deepTau_syst_highpT_extrap",
                             "deepTau_stat1_dm0", "deepTau_stat2_dm0", "deepTau_stat1_dm1", "deepTau_stat2_dm1", "deepTau_stat1_dm10", "deepTau_stat2_dm10", "deepTau_stat1_dm11", "deepTau_stat2_dm11", 
                             "deepTau_syst_alleras", "deepTau_syst_era", "deepTau_syst_dm0", "deepTau_syst_dm1", "deepTau_syst_dm10", "deepTau_syst_dm11",
                              "etauFR", "mutauFR", "eleReco", "eleIso", "muIso", "muId"]),
            Feature("bTagweightReshape", "bTagweightReshape", binning=(30, 0, 2),
                x_title=Label("b-tag reshaping weight"), tags=["base", "weights"], noData=True,
                central="jer", systematics=self.jme_systs + self.btag_systs_nojec), # techincally btag does not depend on JER but the branch in JER varied ntuples is called btagweightReshape_smeared_up/down ....
            Feature("bTagweightReshapeExtrapFactor", "bTagweightReshapeExtrapFactor", binning=(30, 0.5, 1.5),
                x_title=Label("b-tag extrapolation factor for reshaping weight"), tags=["weights"], noData=True,
                central="jer", systematics=self.jme_systs), # systematics=self.btag_systs_nojec
            Feature("bTagweightReshapeCorr", "{{bTagweightReshape}}*{{bTagweightReshapeExtrapFactor}}", binning=(30, 0, 2),
                x_title=Label("b-tag reshaping weight (with r-factor)"), tags=["weights"], noData=True,
                systematics=self.jec_systs + self.btag_systs_nojec),
            Feature("fatjet_pnet_SF", "fatjet_pNet_LP_SF", binning=(30, 0, 2.),
                x_title=Label("FatJet ParticleNet SF"), tags=["base", "weights"], noData=True,
                systematics=["fatjet_pnet"]), # self.jec_systs+ not needed to add jec_systs there, it would cause issues with naming of variable
            Feature("fatjet_pnet_SF_uncertOnly", "fatjet_pNet_SF_uncertOnly", binning=(30, 0, 2.),
                x_title=Label("FatJet ParticleNet SF (bkg has nominal=1)"), tags=["base", "weights"], noData=True,
                systematics=["fatjet_pnet_HHlike", "fatjet_pnet_TTlike_ptLt300", "fatjet_pnet_TTlike_pt300To400", "fatjet_pnet_TTlike_ptGt400", 
                             "fatjet_pnet_DYlike_ptLt300", "fatjet_pnet_DYlike_pt300To400", "fatjet_pnet_DYlike_ptGt400"]), 
            Feature("pdfWeight", "pdfWeight", binning=(30, 0.5, 1.5),
                x_title=Label("PDF weight"), tags=["weights"], noData=True,
                systematics=["pdf"]),
            Feature("scaleWeight", "scaleWeight", binning=(30, 0.5, 1.5),
                x_title=Label("QCD renomrlization scale weight"), tags=["weights"], noData=True,
                systematics=["qcd_scale_multi"]),
            Feature("topKinWeight", "topKinWeight", binning=(30, 0.4, 1.1),
                x_title=Label("Top kinematic reweighting"), tags=["weights"], noData=True,
                systematics=["top_pt_reweighting"]),
            Feature("totalSFWeight", "puWeight*trigSF*idAndIsoAndFakeSF*L1PreFiringWeight_Nom*PUjetID_SF*pdfWeight*scaleWeight", binning=(30, 0.2, 1.8),
                x_title=Label("Total SFs (PU,ID-ISO,L1Pref,PU,PUJetID,PDF,Scale)"), tags=["weights"], noData=True),
            #  add boostedTau SF systematics

            # LHE variables (MC only)
            Feature("LHE_Vpt", "LHE_Vpt", binning=(100, 0, 1000), noData=True,
                x_title=Label("LHE PtZ"), units="GeV", tags=["lhe"]),
            Feature("LHE_HT", "LHE_HT", binning=(100, 0, 1000), noData=True,
                x_title=Label("LHE HT"), units="GeV", tags=["lhe"]),
            Feature("LHE_HT_low", "LHE_HT", binning=(100, 0, 130), noData=True,
                x_title=Label("LHE HT"), units="GeV", tags=["lhe"]),
            Feature("LHE_HT_high", "LHE_HT", binning=(100, 0, 3000), noData=True,
                x_title=Label("LHE HT"), units="GeV", tags=["lhe"]),
            Feature("LHE_HT_variableBinning", "LHE_HT",
                #                                       1 GeV                                     5 GeV                                    25 GeV                                          100 GeV
                binning=np.concatenate([np.linspace(0., 200, 200, endpoint=False), np.linspace(200, 600, 80, endpoint=False), np.linspace(600, 1500, 36, endpoint=False), np.linspace(1500, 5000,35, endpoint=True)]),
                noData=True, x_title=Label("LHE HT"), units="GeV", tags=["lhe"]),
            Feature("LHE_Njets", "LHE_Njets", binning=(5, 0, 5), noData=True,
              x_title=Label("LHE Njets"), tags=["lhe"]),
            Feature("LHE_NpLO", "LHE_NpLO", binning=(5, 0, 5), noData=True,
              x_title=Label("LHE Nb of partons at LO"), tags=["lhe"]),
            Feature("LHE_NpNLO", "LHE_NpNLO", binning=(5, 0, 5), noData=True,
              x_title=Label("LHE Nb of partons at NLO"), tags=["lhe"]),
            
            # Gen variables (MC only & only when enabled, usually signal only)
            Feature("genXbb_pgdId", "genXbb_pgdId", binning=(30, 0, 30), noData=True,
                x_title=Label("PDG ID of X->bb at gen level"), tags=["signal"]),
            Feature("genXbb_pt", "genXbb_pt", binning=(20, 20, 220),
                x_title=Label("gen X(to bb) p_{T}"), selection="genXbb_GenPartIdx>=0",
                units="GeV", tags=["signal"]),
            Feature("genXbb_pt_high", "genXbb_pt", binning=(30, 20, 500),
                x_title=Label("gen X(to bb) p_{T}"), selection="genXbb_GenPartIdx>=0",
                units="GeV", tags=["signal"]),
            Feature("genXbb_eta", "genXbb_eta", binning=(20, -3., 3.),
                x_title=Label("gen X(to bb) #eta"), selection="genXbb_GenPartIdx>=0", tags=["signal"]),
            Feature("genXbb_phi", "genXbb_phi", binning=phi_binning,
                x_title=Label("gen X(to bb) #phi"), selection="genXbb_GenPartIdx>=0", tags=["signal"]),
            Feature("genXbb_mass", "genXbb_mass", binning=(40, 0, 150),
                x_title=Label("X(bb) mass"),
                units="GeV", tags=["signal"]),
            
            # Feature("genXtautau_pgdId", "genXtautau_pgdId", binning=(30, 0, 30), noData=True,
            #     x_title=Label("PDG ID of X->tautau at gen level"), tags=["signal"]),
            Feature("genXtautau_pt", "genXtautau_pt", binning=(20, 20, 220),
                x_title=Label("gen X(to bb) p_{T}"), selection="genXtautau_GenPartIdx>=0",
                units="GeV", tags=["signal"]),
            Feature("genXtautau_pt_high", "genXtautau_pt", binning=(30, 20, 500),
                x_title=Label("gen X(to bb) p_{T}"), selection="genXtautau_GenPartIdx>=0",
                units="GeV", tags=["signal"]),
            Feature("genXtautau_eta", "genXtautau_eta", binning=(20, -3., 3.),
                x_title=Label("gen X(to bb) #eta"), selection="genXtautau_GenPartIdx>=0", tags=["signal"]),
            Feature("genXtautau_phi", "genXtautau_phi", binning=phi_binning,
                x_title=Label("gen X(to bb) #phi"), selection="genXtautau_GenPartIdx>=0", tags=["signal"]),
            Feature("genXtautau_mass", "genXtautau_mass", binning=(40, 0, 150),
                x_title=Label("X(#tau^{+}#tau^{-}) mass"),
                units="GeV", tags=["signal"]),
            
            Feature("gen_b1_pt", "gen_b1_pt", binning=(20, 20, 220),
                x_title=Label("gen b_{1} p_{T}"), selection="gen_b1_GenPartIdx>=0",
                units="GeV", tags=["signal"]),
            Feature("gen_b1_pt_high", "gen_b1_pt", binning=(30, 20, 500),
                x_title=Label("gen b_{1} p_{T}"), selection="gen_b1_GenPartIdx>=0",
                units="GeV", tags=["signal"]),
            Feature("gen_b1_eta", "gen_b1_eta", binning=(20, -3., 3.),
                x_title=Label("gen b_{1} #eta"), selection="gen_b1_GenPartIdx>=0", tags=["signal"]),
            Feature("gen_b1_phi", "gen_b1_phi", binning=phi_binning,
                x_title=Label("gen b_{1} #phi"), selection="gen_b1_GenPartIdx>=0", tags=["signal"]),
            Feature("gen_b2_pt", "gen_b2_pt", binning=(20, 20, 220),
                x_title=Label("gen b_{2} p_{T}"), selection="gen_b2_GenPartIdx>=0",
                units="GeV", tags=["signal"]),
            Feature("gen_b2_pt_high", "gen_b2_pt", binning=(30, 20, 500),
                x_title=Label("gen b_{2} p_{T}"), selection="gen_b2_GenPartIdx>=0",
                units="GeV", tags=["signal"]),
            Feature("gen_b2_eta", "gen_b2_eta", binning=(20, -3., 3.),
                x_title=Label("gen b_{2} #eta"), selection="gen_b2_GenPartIdx>=0", tags=["signal"]),
            Feature("gen_b2_phi", "gen_b2_phi", binning=phi_binning,
                x_title=Label("gen b_{2} #phi"), selection="gen_b2_GenPartIdx>=0", tags=["signal"]),

            Feature("gen_dR_tautau", "gen_deltaR_tautau",
                binning=(50, 0, 6),
                x_title=Label("Gen #Delta R (#tau_{1}, #tau_{2}) (incl. #mu)"), tags=["signal"]),
            Feature("gen_dR_tautau_low", "gen_deltaR_tautau", 
                binning=(50, 0, 0.5),
                x_title=Label("Gen #Delta R (#tau_{1}, #tau_{2}) (incl. #mu)"), tags=["signal"]),
            Feature("gen_dR_daudau", "gen_deltaR_daudau",
                binning=(50, 0, 6),
                x_title=Label("Gen #Delta R (#tau_{1}, #tau_{2}) (visible energy)"), tags=["signal"]),
            Feature("gen_dR_daudau_low", "gen_deltaR_daudau", 
                binning=(50, 0, 0.5),
                x_title=Label("Gen #Delta R (#tau_{1}, #tau_{2}) (visible energy)"), tags=["signal"]),
            Feature("gen_dR_bb", "gen_deltaR_bb",
                binning=(50, 0, 6),
                x_title=Label("Gen #Delta R (b_{1}, b_{2})"), tags=["signal"]),
            Feature("gen_dR_bb_low", "gen_deltaR_bb", 
                binning=(50, 0, 0.5),
                x_title=Label("Gen #Delta R (b_{1}, b_{2})"), tags=["signal"]),
            
            Feature("gen_deltaR_XX", "gen_deltaR_XX",
                binning=(50, 0, 6),
                x_title=Label("Gen #Delta R (Xbb,X#tau#tau)"), tags=["signal"]),
        ]
        return ObjectCollection(features)
    
    def get_rebinning_target_bin_count(self, feature, category, region):
        """ Target bin count for FeatureHistogramRebin """
        print("### get_rebinning_target_bin_count not implemented")
        return 10
    
    def add_weights(self):
        from copy import copy
        weights = DotDict()
        weights.default = "1"

        # These weights are used for PreCounter
        weights.total_events_weights = ["genWeightFixed"] # DYstitchWeight, "puWeight"

        weights.base_noWeights = ["genWeight", "DYstitchWeight"]

        weights.all = ["genWeightFixed", "puWeight", "trigSF",
            "idAndIsoAndFakeSF", "L1PreFiringWeight", "PUjetID_SF",
            "DYstitchWeight", "pdfWeight", "scaleWeight"
            ]
        if self.year == 2018:
            weights.all.append("hem_weight") # hem issue is only for 2018
        elif self.year >= 2016 and self.year <= 2017: pass
        else: raise ValueError()
        for category in self.categories:
            weights[category.name] = copy(weights.all) # very important to copy otherwise all updates are common to categories !
            if not "resolved_" in category.name:
                # weights[category.name].append("fatjet_pnet_SF") # TODO choose uncertOnly or regular
                weights[category.name].append("fatjet_pnet_SF_uncertOnly")
                weights[category.name].append("topKinWeight")
            if not "boosted_bb_boostedTau" in category.name: # we only consider boosted_bb for boostedTau thus no need for AK4 btag SFs
                weights[category.name].append("bTagweightReshape")
                weights[category.name].append("bTagweightReshapeExtrapFactor")
            if "boostedTau" in category.name:
                weights[category.name].append("boostedTau_SF") # adding weight but without the systematics are these are more easily done with a lognormal
                weights[category.name].remove("trigSF") ################################# TODO TODO HACK to fix the trigSF for MET in prod_250516
                weights[category.name].append("trigSF_KLUB_MET")
        
        weights["crossTrigger_debug"] = ["genWeightFixed", "DYstitchWeight"]
        return weights

    def get_weights_systematics(self, list_of_weights, isMC=False, category=None): # override base implementation to skip useless systematics
        systematics = []
        config_systematics = self.systematics.names()
        if isMC:
            for weight in list_of_weights:
                try:
                    feature = self.features.get(weight)
                except ValueError:
                    continue

                for syst in feature.systematics:
                    if syst not in systematics:
                        assert syst in config_systematics
                        if category:
                            if "boostedTau" in category.name:
                                if syst.startswith("deepTau_"): continue
                                if syst in ["etauFR", "mutauFR", "trigSFele", "trigSFmu"] or syst.startswith("trigSFDM"): continue
                                if syst.startswith("CMS_btag_"): continue
                            if not "boosted_bb" in category.name:
                                if syst == "fatjet_pnet": continue

                        systematics.append(syst)
                
        return systematics

    def add_systematics(self):
        # See https://gitlab.cern.ch/cms-analysis/general/systematics for naming conventions

        cats_lepton_systs = [] # categories that have event migration due to tau energy scale or electron scale/smearing
        cats_jet_systs = [] # same but JEC/JES
        for category in self.categories:
            # print("#################### HACK disable systs")
            # break
            # Because of pairType filter in hhlepton we actually need to add lepton systs for all categories
            cats_lepton_systs.append(category.name)
            # for preprocess we need to run svfit with variations (to be able to use it easily in Categorization, otherwise it's not strictly necessary)
            cats_jet_systs.append(category.name)


            #if category.name in ["baseline", "baseline_sr", "etau", "mutau", "tautau"]:
            #    cats_lepton_systs.append(category.name)
            #if "elliptical_cut" in category.name or "orthogonal_cut" in category.name:
                #cats_lepton_systs.append(category.name)
                #cats_jet_systs.append(category.name)

        systematics = [
            Systematic("central", "", directions={"central":""}),

            # Tau energy scale
            # should decorrelate between real taus and electrons faking tau
            # 2016 pre&post are considered as one year, contrary to tau eff corrections
            Systematic("tes", "_corr", label="TES", datacard_label=f"CMS_scale_t_{self.year}", module_syst_type=["tau_syst", "met_syst"], affected_categories=cats_lepton_systs),

            # JER (jet energy resolution, smearing of jet energy applied on MC only). NOT PROPAGATED TO MET (not recommended by default by JME, but could be tried)
            # recommended to be uncorrelated across years of run2 https://twiki.cern.ch/twiki/bin/view/CMS/JetResolution#Run2_JER_uncertainty_correlation (unclear about 2016 splitting)
            Systematic("jer", "_smeared", label="JES", datacard_label=f"CMS_res_j_{self.year_period}", module_syst_type=["jet_syst"], affected_categories=cats_jet_systs), # systematic variation of smearing
            ## JEC (jet energy corrections). Propagated to MET as . Includes JER nominal
            # Split 11-ways
            Systematic("jec_1", "_smeared_FlavorQCD", label="FlavorQCD", datacard_label="CMS_scale_j_FlavorQCD", module_syst_type=["jet_syst", "met_syst"], affected_categories=cats_jet_systs), 
            Systematic("jec_2", "_smeared_RelativeBal", label="RelativeBal", datacard_label="CMS_scale_j_RelativeBal", module_syst_type=["jet_syst", "met_syst"], affected_categories=cats_jet_systs), 
            Systematic("jec_3", "_smeared_HF", label="HF", datacard_label="CMS_scale_j_HF", module_syst_type=["jet_syst", "met_syst"], affected_categories=cats_jet_systs), 
            Systematic("jec_4", "_smeared_BBEC1", label="BBEC1", datacard_label="CMS_scale_j_BBEC1", module_syst_type=["jet_syst", "met_syst"], affected_categories=cats_jet_systs), 
            Systematic("jec_5", "_smeared_EC2", label="EC2", datacard_label="CMS_scale_j_EC2", module_syst_type=["jet_syst", "met_syst"], affected_categories=cats_jet_systs), 
            Systematic("jec_6", "_smeared_Absolute", label="Absolute", datacard_label="CMS_scale_j_Absolute", module_syst_type=["jet_syst", "met_syst"], affected_categories=cats_jet_systs), 
            Systematic("jec_7", f"_smeared_BBEC1_{self.year}", datacard_label=f"CMS_scale_j_BBEC1_{self.year}", label=f"BBEC1_{self.year}", module_syst_type=["jet_syst", "met_syst"], affected_categories=cats_jet_systs), 
            Systematic("jec_8", f"_smeared_EC2_{self.year}", datacard_label=f"CMS_scale_j_EC2_{self.year}", label=f"EC2_{self.year}", module_syst_type=["jet_syst", "met_syst"], affected_categories=cats_jet_systs), 
            Systematic("jec_9", f"_smeared_Absolute_{self.year}", datacard_label=f"CMS_scale_j_Absolute_{self.year}", label=f"Absolute_{self.year}", module_syst_type=["jet_syst", "met_syst"], affected_categories=cats_jet_systs), 
            Systematic("jec_10", f"_smeared_HF_{self.year}", datacard_label=f"CMS_scale_j_HF_{self.year}", label=f"HF_{self.year}", module_syst_type=["jet_syst", "met_syst"], affected_categories=cats_jet_systs), 
            Systematic("jec_11", f"_smeared_RelativeSample_{self.year}", datacard_label=f"CMS_scale_j_RelativeSample_{self.year}", label=f"RelativeSample_{self.year}", module_syst_type=["jet_syst", "met_syst"], affected_categories=cats_jet_systs), 
            # unsplit (to be used instead of the 11-ways)
            Systematic("jec", "_Total", datacard_label=f"CMS_scale_j_{self.year_period}", module_syst_type=["jet_syst", "met_syst"], affected_categories=cats_jet_systs), 

            # MET central values
            Systematic("met_smearing", ("MET", "MET_smeared")),
            Systematic("met_smearing_xycorr", ("MET", "MET_smeared_xycorr")),
            Systematic("met_tes_electron_xycorr", ("MET", "MET_tes_electron_xycorr")),
            # MET uncertainties
            Systematic("met_unclustered", "_unclustered", datacard_label=f"CMS_scale_met_unclustered_energy_{self.year_period}", label="Unclustered energy", module_syst_type=["met_syst"], affected_categories=cats_jet_systs),

            # used only to plot MET corrected variables with systematics. NOT TO BE RUN AS AN ACTUAL SYSTEMATIC IN PREPROCESS
            # I think it is intended for plotting MET with a smear tag, so that it replaces "MET" with "MET_smeared...." only for MC
            # actually does not work as PrePlot does not use the systematic input, but the central one, because the syst name is not the same...
            # Systematic("jer_MET", ("MET", "MET_smeared"), up="_up", down='_down'), # no MET smearing
            # Systematic("tes_MET", ("MET", "MET_tes_xycorr"), up="_corr_up", down='_corr_down'),
            # Systematic("jec_MET_1", ("MET", "MET_tes_xycorr"), up="_FlavorQCD_up", down='_FlavorQCD_down'),
            # Systematic("jec_MET_2", ("MET", "MET_tes_xycorr"), up="_RelativeBal_up", down='_RelativeBal_down'),
            # Systematic("jec_MET_3", ("MET", "MET_tes_xycorr"), up="_HF_up", down='_HF_down'),
            # Systematic("jec_MET_4", ("MET", "MET_tes_xycorr"), up="_BBEC1_up", down='_BBEC1_down'),
            # Systematic("jec_MET_5", ("MET", "MET_tes_xycorr"), up="_EC2_up", down='_EC2_down'),
            # Systematic("jec_MET_6", ("MET", "MET_tes_xycorr"), up="_Absolute_up", down='_Absolute_down'),
            # Systematic("jec_MET_7", ("MET", "MET_tes_xycorr"), up=f"_BBEC1_{self.year}_up", down=f'_BBEC1_{self.year}_down'),
            # Systematic("jec_MET_8", ("MET", "MET_tes_xycorr"), up=f"_EC2_{self.year}_up", down=f'_EC2_{self.year}_down'),
            # Systematic("jec_MET_9", ("MET", "MET_tes_xycorr"), up=f"_Absolute_{self.year}_up", down=f'_Absolute_{self.year}_down'),
            # Systematic("jec_MET_10", ("MET", "MET_tes_xycorr"), up=f"_HF_{self.year}_up", down=f'_HF_{self.year}_down'),
            # Systematic("jec_MET_11", ("MET", "MET_tes_xycorr"), up=f"_RelativeSample_{self.year}_up", down=f'_RelativeSample_{self.year}_down'),
            # Systematic("jec_MET", ("MET", "MET_tes_xycorr"), up="_Total_up", down='_Total_down'),
            # Systematic("met_unclustered_MET", ("MET", "MET_tes_xycorr"), up="_unclustered_up", down="_unclustered_down", label="Unclustered energy"),

            # Electrons (see https://twiki.cern.ch/twiki/bin/view/CMS/EgammaRunIIRecommendations#Recommendations_on_Combining_Sys for correlation instructions)
            # note : no leading underscore in up/down, due to framework bug (basically if central="" then no underscore in up/down)
            Systematic("ele_scale", "_scale", datacard_label=f"CMS_scale_e_{self.year}", module_syst_type=["electron_syst", "met_syst"], affected_categories=cats_lepton_systs),
            Systematic("ele_resolution", "_smear", datacard_label=f"CMS_res_e", module_syst_type=["electron_syst", "met_syst"], affected_categories=cats_lepton_systs),

            Systematic("prefiring_central", "_Nom"),
            Systematic("prefiring", "", up="_Up", down="_Dn", datacard_label=f"CMS_l1_ecal_prefiring_{self.year}"),

            # event weights systematics, from idAndIsoAndFakeSF
            # DeepTauVSJet pt binned
            Systematic("deepTau_stat_highpT_bin1", "_tau_vsjet_pt_stat_highpT_bin1", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_pt_stat_highpT_bin1_{self.year_period}"),
            Systematic("deepTau_stat_highpT_bin2", "_tau_vsjet_pt_stat_highpT_bin1", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_pt_stat_highpT_bin2_{self.year_period}"),
            Systematic("deepTau_syst_highpT", "_tau_vsjet_pt_syst_highpT", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_pt_syst_highpT"),
            Systematic("deepTau_syst_highpT_extrap", "_tau_vsjet_pt_syst_highpT_extrap", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_pt_syst_highpT_extrap"),
            # DeepTauVSJet dm-binned
            Systematic("deepTau_stat1_dm0", "_tau_vsjet_dm_stat1_dm0", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat1_DM0_{self.year_period}"),
            Systematic("deepTau_stat2_dm0", "_tau_vsjet_dm_stat2_dm0", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat2_DM0_{self.year_period}"),
            Systematic("deepTau_stat1_dm1", "_tau_vsjet_dm_stat1_dm1", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat1_DM1_{self.year_period}"),
            Systematic("deepTau_stat2_dm1", "_tau_vsjet_dm_stat2_dm1", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat2_DM1_{self.year_period}"),
            Systematic("deepTau_stat1_dm10", "_tau_vsjet_dm_stat1_dm10", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat1_DM10_{self.year_period}"),
            Systematic("deepTau_stat2_dm10", "_tau_vsjet_dm_stat2_dm10", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat2_DM10_{self.year_period}"),
            Systematic("deepTau_stat1_dm11", "_tau_vsjet_dm_stat1_dm11", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat1_DM11_{self.year_period}"),
            Systematic("deepTau_stat2_dm11", "_tau_vsjet_dm_stat2_dm11", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat2_DM11_{self.year_period}"),
            Systematic("deepTau_syst_alleras", "_tau_vsjet_dm_syst_alleras", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_pt_syst_alleras"),
            Systematic(f"deepTau_syst_era", f"_tau_vsjet_dm_syst_{self.year}{('_'+ self.runPeriod if self.runPeriod else '')}", datacard_label=f"CMS_eff_t_{self.year_period}"),
            Systematic("deepTau_syst_dm0", f"_tau_vsjet_dm_syst_{self.year}{('_'+ self.runPeriod if self.runPeriod else '')}_dm0", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_syst_DM0_{self.year_period}"),
            Systematic("deepTau_syst_dm1", f"_tau_vsjet_dm_syst_{self.year}{('_'+ self.runPeriod if self.runPeriod else '')}_dm1", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_syst_DM1_{self.year_period}"),
            Systematic("deepTau_syst_dm10", f"_tau_vsjet_dm_syst_{self.year}{('_'+ self.runPeriod if self.runPeriod else '')}_dm10", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_syst_DM10_{self.year_period}"),
            Systematic("deepTau_syst_dm11", f"_tau_vsjet_dm_syst_{self.year}{('_'+ self.runPeriod if self.runPeriod else '')}_dm11", datacard_label=f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_syst_DM11_{self.year_period}"),

            #Systematic("jetTauFakes", "", up="_tau_vsjet_up", down="_tau_vsjet_down", decorrelate="year"),
            # the follwoing should rather be named     CMS_fake_t_DeepTau2017v2p1_VSe and CMS_fake_t_DeepTau2018v2p1_VSmu (they are not energy scales)
            Systematic("etauFR", "_tau_vse", datacard_label=f"CMS_scale_t_DeepTau2017v2p1_genElectron_{self.year}"), # should be split by eta bin
            Systematic("mutauFR", "_tau_vsmu", datacard_label=f"CMS_scale_t_DeepTau2017v2p1_genMuon_{self.year}"), # should be split by eta region

            Systematic("eleReco", "", up="_ele_reco_up", down="_ele_reco_down", datacard_label="CMS_eff_e_reco"), # eleReco & eleIso correlated : https://twiki.cern.ch/twiki/bin/view/CMS/EgammaRunIIRecommendations
            Systematic("eleIso", "", up="_ele_iso_up", down="_ele_iso_down", datacard_label="CMS_eff_e_id"), # actually electron MVA ID SFs, correlated https://twiki.cern.ch/twiki/bin/view/CMS/EgammaRunIIRecommendations#Recommendations_on_Combining_Sys
            # https://twiki.cern.ch/twiki/bin/view/CMS/MuonUL2018
            Systematic("muIso", "", up="_muon_iso_up", down="_muon_iso_down", datacard_label="CMS_eff_m_iso_total"),
            Systematic("muId", "", up="_muon_id_up", down="_muon_id_down", datacard_label="CMS_eff_m_id_total"),

            Systematic("trigSFele", "", up="_eleUp", down="_eleDown", datacard_label=f"CMS_B2G25004_trig_eff_ele_{self.year}"),
            Systematic("trigSFmu", "", up="_muUp", down="_muDown", datacard_label=f"CMS_B2G25004_trig_eff_mu_{self.year}"),
            Systematic("trigSFDM0", "", up="_DM0Up", down="_DM0Down", datacard_label=f"CMS_B2G25004_trig_eff_tau_DM0_{self.year}"),
            Systematic("trigSFDM1", "", up="_DM1Up", down="_DM1Down", datacard_label=f"CMS_B2G25004_trig_eff_tau_DM1_{self.year}"),
            Systematic("trigSFDM10", "", up="_DM10Up", down="_DM10Down", datacard_label=f"CMS_B2G25004_trig_eff_tau_DM10_{self.year}"),
            Systematic("trigSFDM11", "", up="_DM11Up", down="_DM11Down", datacard_label=f"CMS_B2G25004_trig_eff_tau_DM11_{self.year}"),
            Systematic("trigSFmet", "", up="_met_statup", down="_met_statdown", datacard_label=f"CMS_B2G25004_trig_eff_met_{self.year}"),

            Systematic("PUjetID", "", up="_up", down="_down", datacard_label=f"CMS_eff_j_PUJetID_eff_{self.year_period}"),
            Systematic("pu", "", up="Up", down="Down", datacard_label=f"CMS_pileup_13TeV"),
            Systematic("empty", "", up="", down=""),

            # btag shape uncertainties (there is also the JEC variations to use as well). 2016 pre&postVFP have to be decorrelated
            Systematic("CMS_btag_cferr1", "_smeared_cferr1", datacard_label=f"CMS_btag_fullShape_cferr1"),
            Systematic("CMS_btag_cferr2", "_smeared_cferr2", datacard_label=f"CMS_btag_fullShape_cferr2"),
            Systematic("CMS_btag_hf", "_smeared_hf", datacard_label=f"CMS_btag_fullShape_hf"),
            Systematic("CMS_btag_hfstats1", "_smeared_hfstats1", datacard_label=f"CMS_btag_fullShape_hfstats1_{self.year_period}"),
            Systematic("CMS_btag_hfstats2", "_smeared_hfstats2", datacard_label=f"CMS_btag_fullShape_hfstats2_{self.year_period}"),
            Systematic("CMS_btag_lf", "_smeared_lf", datacard_label=f"CMS_btag_fullShape_lf"),
            Systematic("CMS_btag_lfstats1", "_smeared_lfstats1", datacard_label=f"CMS_btag_fullShape_lfstats1_{self.year_period}"),
            Systematic("CMS_btag_lfstats2", "_smeared_lfstats2", datacard_label=f"CMS_btag_fullShape_lfstats2_{self.year_period}"),

            Systematic("fatjet_pnet", "", datacard_label=f"CMS_B2G25004_fatjet_bb_tagging_eff_{self.year}", # FatJet ParticleNet XbbVsQCD scale factors 
                       datacard_label_perProcess=(lambda p: f"CMS_B2G25004_fatjet_bb_tagging_eff_{self.year}_"+("signal" if (p.startswith("ggXZZbbtt") or p.startswith("Zprime_") or "_signal" in p) else "background"))), 
            #splitting 
            Systematic("fatjet_pnet_HHlike", "_HHlike", datacard_label=f"CMS_Xbbtag_comb_total"), # FatJet ParticleNet XbbVsQCD scale factors for signal
            Systematic("fatjet_pnet_TTlike_ptLt300",    "_TTlike_ptLt300", datacard_label=f"CMS_B2G25004_Xbbtag_TTlike_ptLt300_{self.year}"),
            Systematic("fatjet_pnet_TTlike_pt300To400", "_TTlike_pt300To400", datacard_label=f"CMS_B2G25004_Xbbtag_TTlike_pt300To400_{self.year}"),
            Systematic("fatjet_pnet_TTlike_ptGt400",    "_TTlike_ptGt400", datacard_label=f"CMS_B2G25004_Xbbtag_TTlike_ptGt400_{self.year}"),
            Systematic("fatjet_pnet_DYlike_ptLt300",    "_DYlike_ptLt300", datacard_label=f"CMS_B2G25004_Xbbtag_DYlike_ptLt300_{self.year}"),
            Systematic("fatjet_pnet_DYlike_pt300To400", "_DYlike_pt300To400", datacard_label=f"CMS_B2G25004_Xbbtag_DYlike_pt300To400_{self.year}"),
            Systematic("fatjet_pnet_DYlike_ptGt400",    "_DYlike_ptGt400", datacard_label=f"CMS_B2G25004_Xbbtag_DYlike_ptGt400_{self.year}"),

            Systematic("pdf", "", ), # pdf uncertainties
            Systematic("qcd_scale_multi", "", directions={str(i) : f"_{i}" for i in range(6)}, take_envelope=True, envelope_syst_name="qcd_scale", # we take the envelope of all 6 variations
            ),
            Systematic("qcd_scale", "", up="_envelope_up", down="_envelope_down",
                datacard_label="QCDscale", # see https://cms-analysis.docs.cern.ch/guidelines/systematics/systematics/systematics_master.yml
                datacard_label_perProcess=(lambda p: "QCDscale_"+("ggH" if p.startswith("ggXZZbbtt") else "BSMsignal" if p.startswith("Zprime_") else {
                    "wjets":"V", "dy":"V", "ewk":"V", "tt":"ttbar_ACCEPT", "tw":"t", "singlet":"t", "vv":"VV", "vvv":"VVV", "ttx":"ttH", "wh":"VH", "ttH":"ttH", "ggH_ZZ":"ggH", "ggf_sm":"ggH", "zz_sl_signal":"VV", "zh":"VH", "qcd":"", 
                    "zh_zbb_htt_signal":"VH", "zh_ztt_hbb_signal":"VH", "t_tW_ttX":"t", "ttX":"ttH", "VH":"VH", "wjets_ewk":"V", "VV_VVV_VH":"VV", "vv_v_noParent":"VV",
                    "others":"others", "vv_v":"VV", "higgs":"higgs", "zz_bbtt":"VV"}[p]))), # this line is systs that don't have an official naming
            Systematic("top_pt_reweighting", "", datacard_label="top_pt_reweighting")
        ]
        return ObjectCollection(systematics)

    #@override
    def get_object_expression(self, feature, isMC=False,
            syst_name="central", systematic_direction=""):
        """
        Returns a feature or category's expression including the systematic considered
        Overrides the central NBA for some adjustments
        """
        base_result = super().get_object_expression(feature, isMC=isMC, syst_name=syst_name, systematic_direction=systematic_direction)
        if isinstance(feature, Feature) and feature.get_aux("dnn_clamp_values", False):
            # clamping DNN values, as sometimes approximations inside DNN can lead to value slightly outside range
            # for ex DNN value being -1e-8 (might be due to approximation in sigmoid function ?)
            # NB : std::clamp is defined in <algorithm>
            # print("Clamping DNN value in feature definition")
            return f"std::clamp({base_result}, 0., 1.)"
        return base_result

    # other methods

    def get_channel_from_region(self, region):
        for sign in ["os", "ss"]:
            if region is not None and sign in region.name:
                if region.name.startswith(sign):
                    return ""
                return region.name[:region.name.index("_%s" % sign)]
        return ""

    def get_qcd_regions(self, region, category, wp="", shape_region=None, # shape_region="os_inviso", sym=True
            signal_region_wp="os_iso", sym=None):
        """ Returns the Region objects to be used for QCD estimation, as well as a config dict
        Parameters : 
         - region : signal region (ex : etau_os_iso), should be a Region object
         - category : the category we are in
         - wp : used in case there are different working points of isolation for QCD control regions
         - shape_region: suffix of region name to take the shape from (ex : os_inviso, ss_iso). Is sym=True then this can only be os_inviso. If None automatic depending on category/region
         - signal_region_wp : 
         - sym : if True, the shape is taken from the average of shape_region (ie os_inviso) and ss_iso regions. If False it is taken from shape_region. If None automatic depending on category/region
        Returns : tuple of : 1) dict
             - ss_inviso: region
             - os_inviso : region
             - ss_iso : region
             - shape (if sym=False) : shape region 
             - shape1 & shape2 (if sym=True) : the two shape regions
         2) dict of config 
        """
        # the region must be set and tagged os_iso
        if not region:
            raise Exception("region must not be empty")
        # if not region.has_tag("qcd_os_iso"):
        #     raise Exception("region must be tagged as 'qcd_os_iso' but isn't")

        # the category must be compatible with the estimation technique
        # if category.has_tag("qcd_incompatible"):
        #     raise Exception("category '{}' incompatible with QCD estimation".format(category.name))

        if sym is None or shape_region is None: # automatic determination depending on category/region
            if not (sym is None and shape_region is None): raise ValueError()
            if "boostedTau" in category.name:
                if "tautau" in region.name:
                    shape_region = "ss_iso" # in tautau the shape is completely off in os_inviso (from checks in boostedTau_CR)
                    sym = False
                elif "mutau" in region.name:
                    shape_region = "os_inviso" # shape is better in os_inviso (from checks in boostedTau_CR)
                    sym = False
                else: # etau : QCD negligible
                    shape_region = "ss_iso"
                    sym = False
            else:
                sym = False # could try to set to True
                if ("ZttHbb" in self.name or "ZbbHtt" in self.name) and "resolved" in category.name:
                    shape_region = "os_inviso"
                else:
                    shape_region = "ss_iso" # kind of arbitrary. SS-ISO has much lower stats than OS-invIso in tautau though
            print(f"QCD estimation in {category.name} - region {region.name}. Shape from {shape_region} (sym={sym})")

        if wp != "":
            wp = "__" + wp

        # get other qcd regions
        prefix = region.name[:-len(signal_region_wp)]
        qcd_regions = {"ss_inviso": self.regions.get(prefix + "ss_inviso" + wp)}
        # for the inverted regions, allow different working points
        default_config = ["os_inviso", "ss_iso"]
        for key in default_config:
            region_name = (prefix + key + wp if key != "ss_iso"
                else prefix + "ss_" + signal_region_wp[len("os_"):])
            qcd_regions[key] = self.regions.get(region_name)

        if sym:
            qcd_regions["shape1"] = self.regions.get(prefix + shape_region + wp)
            qcd_regions["shape2"] = self.regions.get(
                prefix + "ss_" + signal_region_wp[len("os_"):])
        else:
            if shape_region == "os_inviso":
                qcd_regions["shape"] = self.regions.get(prefix + shape_region + wp)
            else:
                qcd_regions["shape"] = self.regions.get(
                    prefix + "ss_" + signal_region_wp[len("os_"):])
        qcd_config_dict = {}
        if "boostedTau" in category.name:
            """
            ---------------------- CATEGORY boosted_bb_boostedTau REGION mutau -----------
            ['2017'] : OS/SS=0.615+/-0.340   Iso/InvIso=0.12+/-0.10
            ['2016', '2016_HIPM'] : OS/SS=0.918+/-0.700   Iso/InvIso=-0.00+/-0.13
            ['2018'] : OS/SS=0.476+/-0.431   Iso/InvIso=0.22+/-0.15
            ['2018', '2017', '2016', '2016_HIPM'] : OS/SS=0.634+/-0.258   Iso/InvIso=0.13+/-0.07
            ---------------------- CATEGORY boosted_bb_boostedTau REGION etau -----------
            ['2017'] : OS/SS=4.459+/-7.040   Iso/InvIso=1.5+/-2.4
            ['2016', '2016_HIPM'] : OS/SS=-0.283+/-2.167   Iso/InvIso=-0.1+/-0.6
            ['2018'] : OS/SS=1.291+/-0.847   Iso/InvIso=-0.02+/-0.12
            ['2018', '2017', '2016', '2016_HIPM'] : OS/SS=2.428+/-1.942   Iso/InvIso=0.4+/-0.4
            ---------------------- CATEGORY boosted_bb_boostedTau REGION tautau -----------
            ['2017'] : OS/SS=0.955+/-0.154   Iso/InvIso=0.13+/-0.04
            ['2016', '2016_HIPM'] : OS/SS=1.280+/-0.240   Iso/InvIso=0.14+/-0.05
            ['2018'] : OS/SS=1.007+/-0.128   Iso/InvIso=0.071+/-0.027
            ['2018', '2017', '2016', '2016_HIPM'] : OS/SS=1.053+/-0.093   Iso/InvIso=0.104+/-0.022
            """
            if "mutau" in region.name:
                assert shape_region == "os_inviso", qcd_regions
                # mutau is special : transfer factor is Iso/InvIso
                # use full Run2 factor
                qcd_config_dict["transfer_factor"] = 0.13
                qcd_config_dict["transfer_factor_error"] = 0.07
            elif "etau" in region.name:
                assert shape_region == "ss_iso", (region.name, shape_region)
                # OS/SS factor is OS/SS=2.428+/-1.942  computed in ZZ boostedTau category in Full Run 2 merged
                # (does not really matter because QCD is negligible there anyway)
                qcd_config_dict["transfer_factor"] = 2.428
                qcd_config_dict["transfer_factor_error"] = 1.942
            elif "tautau" in region.name:
                assert shape_region == "ss_iso"
                if self.year == 2016:
                    # in 2016 we merge HIPM and noHIPM for tautau
                    # OS/SS factor is OS/SS=1.280+/-0.240  computed in ZZ boostedTau category in 2016+2016_HIPM merged
                    qcd_config_dict["transfer_factor"] = 1.280
                    qcd_config_dict["transfer_factor_error"] = 0.240
                elif self.year == 2017: # these are equivalent to the regular method for ZZ, but for ZH we thus use the ZZ transfer factors
                    qcd_config_dict["transfer_factor"] = 0.955
                    qcd_config_dict["transfer_factor_error"] = 0.154
                elif self.year == 2018:
                    qcd_config_dict["transfer_factor"] = 1.007
                    qcd_config_dict["transfer_factor_error"] = 0.128
                else: assert False
            
        elif "boosted_bb_HPSTau" in category.name:
            """
            ---------------------- CATEGORY boosted_bb_HPSTau REGION mutau -----------
            ['2017'] : OS/SS=-0.101+/-1.541   Iso/InvIso=-0.7+/-0.9
            ['2016', '2016_HIPM'] : OS/SS=0.918+/-0.405   Iso/InvIso=0.06+/-0.06
            ['2018'] : OS/SS=1.012+/-0.309   Iso/InvIso=0.08+/-0.06
            ['2018', '2017', '2016', '2016_HIPM'] : OS/SS=0.887+/-0.266   Iso/InvIso=0.01+/-0.04
            ---------------------- CATEGORY boosted_bb_HPSTau REGION etau -----------
            ['2017'] : OS/SS=1.394+/-2.445   Iso/InvIso=0.08+/-0.34
            ['2016', '2016_HIPM'] : OS/SS=0.883+/-0.492   Iso/InvIso=0.09+/-0.09
            ['2018'] : OS/SS=1.137+/-0.648   Iso/InvIso=-0.09+/-0.09
            ['2018', '2017', '2016', '2016_HIPM'] : OS/SS=1.052+/-0.439   Iso/InvIso=0.01+/-0.06
            ---------------------- CATEGORY boosted_bb_HPSTau REGION tautau -----------
            ['2017'] : OS/SS=0.340+/-0.625   Iso/InvIso=0.12+/-0.21
            ['2016', '2016_HIPM'] : OS/SS=0.148+/-0.641   Iso/InvIso=0.05+/-0.15
            ['2018'] : OS/SS=0.164+/-0.456   Iso/InvIso=0.06+/-0.13
            ['2018', '2017', '2016', '2016_HIPM'] : OS/SS=0.216+/-0.329   Iso/InvIso=0.08+/-0.09
            """
            assert shape_region == "ss_iso"
            if "mutau" in region.name:
                # use full Run2 factor
                qcd_config_dict["transfer_factor"] = 0.887
                qcd_config_dict["transfer_factor_error"] = 0.266
            elif "etau" in region.name:
                # use full Run2 factor
                qcd_config_dict["transfer_factor"] = 1.052
                qcd_config_dict["transfer_factor_error"] = 0.439
            elif "tautau" in region.name:
                # given that the OS/SS ratio in resolved catgeories is ~1.3, we put 1 with an uncertainty covering also the values obtained for boosted
                qcd_config_dict["transfer_factor"] = 1.
                qcd_config_dict["transfer_factor_error"] = 0.6
            else: assert False
            
        if "transfer_factor" in qcd_config_dict:
            qcd_config_dict["force_transfer_factor"] = True
            qcd_config_dict["yield_region"] = shape_region
        
        return DotDict(qcd_regions), DotDict(qcd_config_dict)

    def get_norm_systematics(self, processes_datasets, category, region):
        """
        Method to extract all normalization systematics from the KLUB files.
        It considers the processes given by the process_group_name and their parents.
        Returns dict : systematic_name -> process name -> string that is either a single number or of style "0.9/1.1" (combine datacard syntax)
        """
        # systematics
        systematics = {}
        all_signal_names = []
        all_background_names = []
        for p in self.processes:
            if p.isSignal:
                all_signal_names.append(p.get_aux("llr_name")
                    if p.get_aux("llr_name", None) else p.name)
            elif not p.isData:
                all_background_names.append(p.get_aux("llr_name")
                    if p.get_aux("llr_name", None) else p.name)

        from cmt.analysis.systReader import systReader
        syst_folder = "files/systematics_ZZ_ZH/"
        print(syst_folder + "systematics_{}.cfg".format(self.year))
        syst = systReader(Task.retrieve_file(self, syst_folder + "systematics_{}.cfg".format(
            self.year)), all_signal_names, all_background_names, None)
        syst.writeOutput(False)
        syst.verbose(False)

        # there seems to be a bug when loading multiple files ? so got rid of etau/mutau that are not used anyway. To investigate. (maybe if file is empty causes a bug ?)
        # channel = self.get_channel_from_region(region)
        # if(channel == "mutau"):
        #     syst.addSystFile(Task.retrieve_file(self, syst_folder
        #         + "systematics_mutau_%s.cfg" % self.year))
        # elif(channel == "etau"):
        #     syst.addSystFile(Task.retrieve_file(self, syst_folder
        #         + "systematics_etau_%s.cfg" % self.year))
        syst.addSystFile(Task.retrieve_file(self, syst_folder + "syst_th.cfg"))
        syst.writeSystematics()
        for isy, syst_name in enumerate(syst.SystNames):
            # if "CMS_scale_t" in syst.SystNames[isy] or "CMS_scale_j" in syst.SystNames[isy]:
            #     continue
            for process in processes_datasets:
                original_process = process
                while True:
                    process_name = (process.get_aux("llr_name")
                        if process.get_aux("llr_name", None) else process.name)
                    if process_name in syst.SystProcesses[isy]:
                        iproc = syst.SystProcesses[isy].index(process_name)
                        systVal = syst.SystValues[isy][iproc]
                        if syst_name not in systematics:
                            systematics[syst_name] = {}
                        systematics[syst_name][original_process.name] = systVal #eval(systVal)
                        break
                    elif process.parent_process:
                        process=self.processes.get(process.parent_process)
                    else:
                        break
        # adding systematics not from cfg files
        if "mutau" in region.name and not "boostedTau" in category.name:
            # https://cms-pub-talk.web.cern.ch/t/muon-object-review-please-fill-the-questionnaire/28609/4
            # only for muon trigger
            systematics["CMS_B2G25004_Muon_WP_mismatch"] = {process.name : "1.05" for process in processes_datasets}
        return systematics
    
    def translate_shape_to_norm_systematic(self, category, region, process_name, syst, resonant_mass=None):
        """ Convert badly behaved shape systematics (typically in low stat boosted categories) to lnN 
        Returns : 
         - False in case the syst should be left as a shape as is
         - a dict containing some of possible keys:
           - log_normal :  the lnN configuration (ex: '1.05' or '1.06/0.95') if it should be converted to lnN
           - smooth : if smoothing should be applied (not compatiblae with log-normal)
           - symmetrize 
        """
        # how to copy a value using regex
        # "tt": 1.([0-9]+),
        # "tt": 1.$1,\n                        "tw": 1.$1,
        if "boosted_bb_boostedTau" in category.name:
            d = {
                f"CMS_scale_t_{self.year}" : {
                    "etau" : {
                        "dy": 1.07,
                        "tt": 1.06,
                        "tw": 1.06,
                        "t_tW_ttX": 1.06,
                        "ttx": 1.10,
                        "higgs": 1.15,
                        "wh": 1.15,
                        "ttH": 1.15,
                        "ggf_sm": 1.15,
                        "zh": 1.15,
                        "vv_v": 1.20,
                        "vv": 1.20,
                        "vvv": 1.20,
                        "wjets": 1.10,
                        "others": 1.10,
                        "zz_sl_signal": 1.06
                    },
                    "mutau" : {
                        "dy": 1.1,
                        "tt": 1.05,
                        "tw": 1.05,
                        "t_tW_ttX": 1.05,
                        "ttx": 1.10,
                        "higgs": 1.10,
                        "wh": 1.10,
                        "ttH": 1.10,
                        "ggf_sm": 1.10,
                        "zh": 1.10,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.10,
                        "zz_bbtt": 1.10,
                        "others": 1.10,
                        "zz_sl_signal": 1.06
                    },
                    "tautau" : {
                        "dy": 1.1,
                        "tt": 1.05,
                        "tw": 1.05,
                        "t_tW_ttX": 1.05,
                        "ttx": 1.10,
                        "higgs": 1.10,
                        "wh": 1.10,
                        "ttH": 1.10,
                        "ggf_sm": 1.10,
                        "zh": 1.10,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.10,
                        "zz_bbtt": 1.10,
                        "others": 1.10,
                        "zz_sl_signal": 1.07
                    },
                },
                f"CMS_scale_met_unclustered_energy_{self.year_period}" : {
                    "etau" : {
                        "dy": 1.10,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.05,
                        "tw": 1.05,
                        "t_tW_ttX": 1.05,
                        "ttx": 1.05,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.10,
                        "zz_bbtt": 1.10,
                        "others": 1.10,
                        "zz_sl_signal": 1.07,
                    },
                    "mutau" : { "all": 1.05,
                        # "dy": 1.05,
                        # "higgs": 1.05,
                        # "wh": 1.05,
                        # "ttH": 1.05,
                        # "ggf_sm": 1.05,
                        # "zh": 1.05,
                        # "tt": 1.05,
                        # "tw": 1.05,
                        # "ttx": 1.05,
                        # "vv_v": 1.10,
                        # "vv": 1.10,
                        # "vvv": 1.10,
                        # "wjets": 1.10,
                        # "zz_bbtt": 1.10,
                        # "tw": 1.05,
                    },
                    "tautau" : {
                        "dy": 1.10,
                        "all": 1.05,
                        # "higgs": 1.05,
                        # "wh": 1.05,
                        # "ttH": 1.05,
                        # "ggf_sm": 1.05,
                        # "zh": 1.05,
                        # "tt": 1.05,
                        # "tw": 1.05,
                        # "ttx": 1.05,
                        # "vv_v": 1.10,
                        # "vv": 1.10,
                        # "vvv": 1.10,
                        # "wjets": 1.05,
                        # "zz_bbtt": 1.10
                    },
                },
                "CMS_scale_j_RelativeBal" : {
                    "etau" : { "all": 1.05,
                        # "dy": 1.05,
                        # "higgs": 1.05,
                        # "wh": 1.05,
                        # "ttH": 1.05,
                        # "ggf_sm": 1.05,
                        # "zh": 1.05,
                        # "tt": 1.05,
                        # "tw": 1.05,
                        # "ttx": 1.05,
                        # "vv_v": 1.10,
                        # "vv": 1.10,
                        # "vvv": 1.10,
                        # "wjets": 1.10,
                        # "zz_bbtt": 1.05
                    },
                    "mutau" : {
                        "dy": 1.05,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.03,
                        "tw": 1.03,
                        "t_tW_ttX": 1.03,
                        "ttx": 1.05,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.15,
                        "zz_bbtt": 1.10,
                        "others": 1.07,
                        "zz_sl_signal": 1.05
                    },
                    "tautau" : {
                        "dy": 1.05,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.03,
                        "tw": 1.03,
                        "t_tW_ttX": 1.03,
                        "ttx": 1.05,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.10,
                        "zz_bbtt": 1.10,
                        "others": 1.10,
                        "zz_sl_signal": 1.05
                    },
                },
                "CMS_scale_j_Absolute" : {
                    "etau" : {
                        "dy": 1.05,
                        "higgs": 1.1,
                        "wh": 1.1,
                        "ttH": 1.1,
                        "ggf_sm": 1.1,
                        "zh": 1.1,
                        "tt": 1.05,
                        "tw": 1.05,
                        "t_tW_ttX": 1.05,
                        "ttx": 1.05,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.10,
                        "zz_bbtt": 1.10,
                        "others": 1.10,
                        "zz_sl_signal": 1.05
                    },
                    "mutau" : {
                        "dy": 1.07,
                        "higgs": 1.07,
                        "wh": 1.07,
                        "ttH": 1.07,
                        "ggf_sm": 1.07,
                        "zh": 1.07,
                        "tt": 1.05,
                        "tw": 1.05,
                        "t_tW_ttX": 1.05,
                        "ttx": 1.10,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.10,
                        "zz_bbtt": 1.10,
                        "others": 1.10,
                        "zz_sl_signal": 1.07
                    },
                    "tautau" : {
                        "dy": 1.05,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.03,
                        "tw": 1.03,
                        "t_tW_ttX": 1.03,
                        "ttx": 1.03,
                        "vv_v": 1.05,
                        "vv": 1.05,
                        "vvv": 1.05,
                        "wjets": 1.05,
                        "zz_bbtt": 1.05,
                        "others": 1.05,
                        "zz_sl_signal": 1.05
                    },
                },
                f"CMS_scale_j_Absolute_{self.year}" : {
                    "etau" : {
                        "dy": 1.05,
                        "higgs": 1.07,
                        "wh": 1.07,
                        "ttH": 1.07,
                        "ggf_sm": 1.07,
                        "zh": 1.07,
                        "tt": 1.05,
                        "tw": 1.05,
                        "t_tW_ttX": 1.05,
                        "ttx": 1.07,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.07,
                        "zz_bbtt": 1.07,
                        "others": 1.07,
                        "zz_sl_signal": 1.05,
                    },
                    "mutau" : {
                        "dy": 1.07,
                        "higgs": 1.07,
                        "wh": 1.07,
                        "ttH": 1.07,
                        "ggf_sm": 1.07,
                        "zh": 1.07,
                        "tt": 1.05,
                        "tw": 1.05,
                        "t_tW_ttX": 1.05,
                        "ttx": 1.07,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.10,
                        "zz_bbtt": 1.10,
                        "others": 1.10,
                        "zz_sl_signal": 1.05,
                    },
                    "tautau" : {
                        "dy": 1.05,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.04,
                        "tw": 1.04,
                        "t_tW_ttX": 1.04,
                        "ttx": 1.05,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.10,
                        "zz_bbtt": 1.10,
                        "others": 1.10,
                        "zz_sl_signal": 1.05,
                    },
                },
                f"CMS_scale_j_BBEC1_{self.year}" : {
                    "etau" : {
                        "dy": 1.05,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.03,
                        "tw": 1.03,
                        "t_tW_ttX": 1.03,
                        "ttx": 1.05,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.05,
                        "zz_bbtt": 1.05,
                        "others": 1.05,
                        "zz_sl_signal": 1.03
                    },
                    "mutau" : {
                        "dy": 1.05,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.03,
                        "tw": 1.03,
                        "t_tW_ttX": 1.03,
                        "ttx": 1.05,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.10,
                        "zz_bbtt": 1.05,
                        "others": 1.05,
                        "zz_sl_signal": 1.03
                    },
                    "tautau" : {
                        "dy": 1.03,
                        "higgs": 1.03,
                        "wh": 1.03,
                        "ttH": 1.03,
                        "ggf_sm": 1.03,
                        "zh": 1.03,
                        "tt": 1.03,
                        "tw": 1.03,
                        "t_tW_ttX": 1.03,
                        "ttx": 1.03,
                        "vv_v": 1.05,
                        "vv": 1.05,
                        "vvv": 1.05,
                        "wjets": 1.05,
                        "zz_bbtt": 1.05,
                        "others": 1.05,
                        "zz_sl_signal": 1.03
                    },
                },
                "CMS_scale_j_BBEC1" : {
                    "etau" : {
                        "all"     :  1.03,
                    },
                    "mutau" : {
                        "dy"     : 1.04,
                        "higgs": 1.03,
                        "wh": 1.03,
                        "ttH": 1.03,
                        "ggf_sm": 1.03,
                        "zh": 1.03,
                        "tt": 1.03,
                        "tw": 1.03,
                        "t_tW_ttX": 1.03,
                        "ttx"    : 1.05,
                        "vv_v": 1.05,
                        "vv": 1.05,
                        "vvv": 1.05,
                        "wjets"  : 1.05,
                        "zz_bbtt": 1.05,
                        "others": 1.05,
                        "zz_sl_signal": 1.04,
                    },
                    "tautau" : {
                        "dy"     : 1.04,
                        "higgs": 1.03,
                        "wh": 1.03,
                        "ttH": 1.03,
                        "ggf_sm": 1.03,
                        "zh": 1.03,
                        "tt": 1.03,
                        "tw": 1.03,
                        "t_tW_ttX": 1.03,
                        "ttx"    : 1.03,
                        "vv_v": 1.05,
                        "vv": 1.05,
                        "vvv": 1.05,
                        "wjets"  : 1.05,
                        "zz_bbtt": 1.05,
                        "others": 1.05,
                        "zz_sl_signal": 1.04,
                    },
                },
                "CMS_scale_j_FlavorQCD" : {
                    "etau" : {
                        "dy"     : 1.04,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.05,
                        "tw": 1.05,
                        "t_tW_ttX": 1.05,
                        "ttx"    : 1.08,
                        "vv_v": 1.08,
                        "vv": 1.08,
                        "vvv": 1.08,
                        "wjets"  : 1.08,
                        "zz_bbtt": 1.08,
                        "others": 1.08,
                        "zz_sl_signal": 1.05,
                    },
                    "mutau" : {
                        "dy"     : 1.05,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.04,
                        "tw": 1.04,
                        "t_tW_ttX": 1.04,
                        "ttx"    : 1.06,
                        "vv_v": 1.06,
                        "vv": 1.06,
                        "vvv": 1.06,
                        "wjets"  : 1.10,
                        "zz_bbtt": 1.10,
                        "others": 1.10,
                        "zz_sl_signal": 1.05,
                    },
                    "tautau" : {
                        "dy"     : 1.05,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.04,
                        "tw": 1.04,
                        "t_tW_ttX": 1.04,
                        "ttx"    : 1.05,
                        "vv_v": 1.05,
                        "vv": 1.05,
                        "vvv": 1.05,
                        "wjets"  : 1.05,
                        "zz_bbtt": 1.05,
                        "others": 1.05,
                        "zz_sl_signal": 1.04,
                    },
                },
                f"CMS_scale_j_RelativeSample_{self.year}" : {
                    "etau" : {
                        "dy"     : 1.06,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.05,
                        "tw": 1.05,
                        "t_tW_ttX": 1.05,
                        "ttx"    : 1.10,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets"  : 1.10,
                        "zz_bbtt": 1.10,
                        "others": 1.10,
                        "zz_sl_signal": 1.06,
                    },
                    "mutau" : {
                        "dy"     : 1.07,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.04,
                        "tw": 1.04,
                        "t_tW_ttX": 1.04,
                        "ttx"    : 1.10,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets"  : 1.10,
                        "zz_bbtt": 1.10,
                        "others": 1.10,
                        "zz_sl_signal": 1.06,
                    },
                    "tautau" : {
                        "dy"     : 1.07,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.04,
                        "tw": 1.04,
                        "t_tW_ttX": 1.04,
                        "ttx"    : 1.04,
                        "vv_v": 1.10,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets"  : 1.05,
                        "zz_bbtt": 1.05,
                        "others": 1.05,
                        "zz_sl_signal": 1.05,
                    },
                },
                "CMS_scale_j_EC2" : { "all" :  1.01 },
                f"CMS_scale_j_EC2_{self.year}" : { "all" : 1.02 },
                "CMS_scale_j_HF" : { "all" : 1.01 },
                f"CMS_scale_j_HF_{self.year}" : { "all" :  1.005 },
                f"CMS_res_j_{self.year_period}" : {"all" : 1.05}, # TODO to check for all masses and also for boosted HPS

                f"CMS_scale_e_{self.year}" :{"etau" : 1.01, "all":False},
                "CMS_res_e" :{"etau" : 1.005, "all":False},
                "CMS_eff_e_reco" : {"etau" : {"all":1.005}, "all":False},
                "CMS_eff_e_id" : {"etau" : {"all":1.02}, "all":False},
                "CMS_eff_m_id_total" :{"all" : 1.004 },
                "CMS_eff_m_iso_total" :{"all" : 1.004 },

                f"CMS_B2G25004_trig_eff_met_{self.year}" : {
                    "mutau": {
                        "signals":1.015,
                        "all":1.025 if self.year == 2016 else 1.018
                    },
                    "all": {
                        "all": 1.065 if self.year == 2016 else 1.04
                    },
                },

                f"CMS_pileup_13TeV" : {"all":{
                    "dy" : 1.06,
                    "tt" : 1.06,
                    "signals" : 1.04,
                    "all" : 1.06
                }},
                f"CMS_eff_j_PUJetID_eff_{self.year_period}" : {"all" : 1.01},
                
                "QCDscale_VV" : {"all" : {
                    "vv_v" : 1.30
                }},
                "QCDscale_t" : {"all" : {"t_tW_ttX":1.25}},
                "QCDscale_others" : {"all" : {"others":1.3}},
            }
        elif "boosted_bb_HPSTau" in category.name:
            d = {
                f"CMS_scale_t_{self.year}" : {
                    "etau" : {
                        "dy": 1.04,
                        "tt": 1.02,
                        "tw": 1.02,
                        "t_tW_ttX": 1.02,
                        "ttx": 1.05,
                        "higgs": 1.03,
                        "wh": 1.03,
                        "ttH": 1.03,
                        "ggf_sm": 1.03,
                        "zh": 1.03,
                        "vv_v": 1.08,
                        "VV_VVV_VH": 1.05,
                        "vv": 1.08,
                        "vvv": 1.08,
                        "wjets": 1.02,
                        "wjets_ewk": 1.02,
                        "zz_bbtt": 1.08,
                        "others": 1.08,
                        "signals": 1.04,
                    },
                    "mutau" : {
                        "dy": 1.05,
                        "tt": 1.02,
                        "tw": 1.02,
                        "t_tW_ttX": 1.02,
                        "ttx": 1.03,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "vv_v": 1.10,
                        "VV_VVV_VH": 1.05,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.05,
                        "wjets_ewk": 1.05,
                        "zz_bbtt": 1.05,
                        "others": 1.05,
                        "signals": 1.04,
                    },
                    "tautau" : {
                        "dy": 1.06,
                        "tt": 1.07,
                        "tw": 1.07,
                        "t_tW_ttX": 1.07,
                        "ttx": 1.07,
                        "higgs": 1.07,
                        "wh": 1.07,
                        "ttH": 1.07,
                        "ggf_sm": 1.07,
                        "zh": 1.07,
                        "vv_v": 1.07,
                        "VV_VVV_VH": 1.07,
                        "vv": 1.07,
                        "vvv": 1.07,
                        "wjets": 1.07,
                        "wjets_ewk": 1.07,
                        "zz_bbtt": 1.07,
                        "others": 1.07,
                        "signals": 1.07,
                    },
                },
                f"CMS_scale_met_unclustered_energy_{self.year_period}" : {
                    "etau" : {
                        "dy": 1.06,
                        "all": 1.04,
                    },
                    "mutau" : {
                        "all": 1.05,
                    },
                    "tautau" : {
                        "all": 1.03,
                    },
                },
                "CMS_scale_j_RelativeBal" : {
                    "etau" : {
                        "dy": 1.05,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.05,
                        "tw": 1.05,
                        "t_tW_ttX": 1.05,
                        "ttx": 1.05,
                        "vv_v": 1.10,
                        "VV_VVV_VH": 1.05,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.10,
                        "wjets_ewk": 1.10,
                        "zz_bbtt": 1.05,
                        "others": 1.05,
                        "zz_sl_signal": 1.05,
                    },
                    "mutau" : {
                        "dy": 1.05,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.03,
                        "tw": 1.03,
                        "t_tW_ttX": 1.03,
                        "ttx": 1.05,
                        "vv_v": 1.10,
                        "VV_VVV_VH": 1.05,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.15,
                        "wjets_ewk": 1.15,
                        "zz_bbtt": 1.10,
                        "others": 1.10,
                        "zz_sl_signal": 1.05,
                    },
                    "tautau" : {
                        "dy": 1.05,
                        "higgs": 1.05,
                        "wh": 1.05,
                        "ttH": 1.05,
                        "ggf_sm": 1.05,
                        "zh": 1.05,
                        "tt": 1.03,
                        "tw": 1.03,
                        "t_tW_ttX": 1.03,
                        "ttx": 1.05,
                        "vv_v": 1.10,
                        "VV_VVV_VH": 1.05,
                        "vv": 1.10,
                        "vvv": 1.10,
                        "wjets": 1.10,
                        "wjets_ewk": 1.10,
                        "zz_bbtt": 1.10,
                        "others": 1.10,
                        "zz_sl_signal": 1.05,
                    },
                },
                "CMS_scale_j_Absolute" : {
                    "etau" : {
                        "all": 1.04
                    },
                    "mutau" : {
                        "all": 1.04
                    },
                    "tautau" : {
                        "tt": 1.04,
                        "all": 1.05,
                    },
                },
                f"CMS_scale_j_Absolute_{self.year}" : {
                    "etau" : {
                        "backgrounds": 1.04,
                        "zz_sl_signal": 1.04,
                    },
                    "mutau" : {
                        "dy": 1.05,
                        "tt": 1.03,
                        "backgrounds": 1.05,
                        "zz_sl_signal": 1.05,
                    },
                    "tautau" : {
                        "backgrounds": 1.04,
                        "zz_sl_signal": 1.04,
                    },
                },
                f"CMS_scale_j_BBEC1_{self.year}" : {
                    "etau" : {
                        "all": 1.02
                    },
                    "mutau" : {
                        "all": 1.02
                    },
                    "tautau" : {
                        "all": 1.02,
                    },
                },
                "CMS_scale_j_BBEC1" : {
                    "etau" : {
                        "all": 1.02,
                    },
                    "mutau" : {
                         "all": 1.02,
                    },
                    "tautau" : {
                         "all": 1.02,
                    },
                },
                "CMS_scale_j_FlavorQCD" : {
                    "etau" : {
                         "all": 1.04,
                    },
                    "mutau" : {
                         "all": 1.04,
                    },
                    "tautau" : {
                         "all": 1.04,
                    },
                },
                f"CMS_scale_j_RelativeSample_{self.year}" : {
                    "etau" : {
                         "all": 1.06,
                    },
                    "mutau" : {
                         "all": 1.06,
                    },
                    "tautau" : {
                         "all": 1.06,
                    },
                },
                "CMS_scale_j_EC2" : { "all" : 1.01 },
                f"CMS_scale_j_EC2_{self.year}" : { "all" : 1.02 },
                "CMS_scale_j_HF" : { "all" : 1.01 },
                f"CMS_scale_j_HF_{self.year}" : { "all" : 1.005 },
                f"CMS_res_j_{self.year_period}" : {"all" : 1.02},

                f"CMS_scale_e_{self.year}" :{"etau" : 1.01, "all":False},
                "CMS_res_e" :{"etau" : 1.005, "all":False},

                "CMS_eff_e_reco" : {"etau" : 1.005, "all":False},
                "CMS_eff_e_id" : {"etau" :1.015, "all":False},
                "CMS_eff_m_id_total" :{"mutau" : 1.004, "all":False },
                "CMS_eff_m_iso_total" :{"mutau" : 1.004, "all":False },

                f"CMS_eff_t_{self.year_period}" : {
                    "tautau": {
                        "dy": 1.012,
                        "signals": 1.015,
                        "all": 1.01
                    },
                    "all": {
                        "dy": 1.01,
                        "signals": 1.008,
                        "tt": 1.003,
                        "all":1.006
                    }
                },
                "CMS_eff_t_DeepTau2017v2p1_VSjet_pt_syst_highpT":{
                    "tautau": {
                        "dy" : 1.03,
                        "tt" : 1.005,
                        "signals" : 1.03,
                        "all" : 1.02,
                    },
                    "all" : {
                        "dy" : 1.01,
                        "tt" : 1.005,
                        "signals" : 1.02,
                        "all" : 1.02,
                    }},
                # "CMS_eff_t_DeepTau2017v2p1_VSjet_pt_syst_highpT" : {
                #     "tautau" : {"all" : 1.015},
                #     "all" : {"all" : 1.005}
                # },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_pt_stat_highpT_bin1_{self.year_period}" : {
                    "tautau" : {"dy" : 1.015, "tt":False, "signals":1.01, "all":1.005},
                    "all" : {"all" : False}
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_pt_stat_highpT_bin2_{self.year_period}" : {
                    "tautau" : {"tt":False, "all" : 1.01},
                    "all" : {"dy":1.004, "signals":1.004, "all" : False}
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_pt_syst_highpT_extrap" : {
                    "tautau" : {"dy" : 1.01, "signals":1.01,  "all":1.003},
                    "all" : {"all" : 1.005}
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat1_DM0_{self.year_period}" : {
                    "tautau" : {"dy" : 1.009, "signals": 1.009, "all" : 1.002,},
                    "all" : {"dy" : 1.005, "signals": 1.005, "all" : False},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat1_DM1_{self.year_period}" : {
                    "tautau" : {"dy":1.015, "signals": 1.01, "all":1.006},
                    "all" : {"dy" : 1.008, "signals": 1.008, "all" : False},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat1_DM10_{self.year_period}" : {
                    "tautau" : { "all" : 1.008},
                    "all" : { "all" : 1.004},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat1_DM11_{self.year_period}" : {
                    "tautau" : { "all" : 1.005},
                    "all" : { "all" : 1.001},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat2_DM0_{self.year_period}" : {
                    "tautau" : { "dy" : 1.012, "signals":1.012, "tt":1.006, "all":1.012},
                    "all" : {"tt":1.002, "all" : 1.006},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat2_DM1_{self.year_period}" : {
                    "tautau" : { "dy" : 1.016, "signals":1.011, "tt":1.011, "all":1.011},
                    "all" : {"all" : 1.007},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat2_DM10_{self.year_period}" : {
                    "tautau" : { "dy" : 1.013, "signals":1.01, "tt":1.008, "all":1.013},
                    "all" : {"all" : 1.006},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat2_DM11_{self.year_period}" : {
                    "tautau" : {"all":1.005},
                    "all" : {"all" : 1.001},
                },
                "CMS_eff_t_DeepTau2017v2p1_VSjet_pt_syst_alleras" : {
                    "tautau" : { "dy" : 1.035, "signals":1.043, "tt":1.025, "all":1.03},
                    "all" : {"signals":1.02, "tt":1.007, "all" : 1.02},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_syst_DM0_{self.year_period}" : {
                    "tautau" : { "dy" : 1.008, "signals":1.008, "tt":1.002, "all":1.005},
                    "all" : {"all" : 1.003},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_syst_DM1_{self.year_period}" : {
                    "tautau" : { "dy" : 1.015 if self.year == 2016 else 1.01, "signals":1.012, "tt":1.008, "all":1.008},
                    "all" : {"all" : 1.005},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_syst_DM10_{self.year_period}" : {
                    "tautau" : { "all" : 1.006},
                    "all" : {"all" : 1.003},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_syst_DM11_{self.year_period}" : {
                    "tautau" : { "all" : 1.005},
                    "all" : {"all" : 1.003},
                },
                f"CMS_scale_t_DeepTau2017v2p1_genElectron_{self.year}":{"etau":{"all": 1.02}, "all":False},
                f"CMS_scale_t_DeepTau2017v2p1_genMuon_{self.year}":{"mutau":{"all": 1.005}, "all":False},

                "CMS_btag_fullShape_lf": {"all":{"backgrounds": 1.04, "signals": 1.05}},
                "CMS_btag_fullShape_hf": {
                    "mutau" : {"all": 1.04},
                    "all" : {"tt": 1.02, "all":1.04}
                },
                "CMS_btag_fullShape_cferr1" : {"all" : {
                    "tt" : 1.12,
                    "all": 1.07
                }},
                "CMS_btag_fullShape_cferr2" : {"all" : {
                    "tt" : 1.07,
                    "all": 1.04
                }},
                f"CMS_btag_fullShape_hfstats1_{self.year}" : {"all":{
                    "signals": 1.01,
                    "all": 1.005,
                }},
                f"CMS_btag_fullShape_hfstats2_{self.year}" : {"all":{
                    "signals": 1.008,
                    "all": 1.008,
                }},
                f"CMS_btag_fullShape_lfstats1_{self.year}" : {"all":{
                    "signals": 1.02,
                    "dy": 1.02,
                    "tt": 1.03,
                    "all": 1.02
                }},
                f"CMS_btag_fullShape_lfstats2_{self.year}" : {"all":{
                    "tt": 1.025,
                    "all": 1.02,
                }},

                f"CMS_eff_j_PUJetID_eff_{self.year_period}" : {"all" : 1.01},
                f"CMS_pileup_13TeV" : {
                    "all":{
                        "dy" : 1.05, # seems to have a real shape effect but not enough stat to really use the template
                        "tt" : 1.05,
                        "signals" : 1.05,
                        "all": 1.05
                    }
                },

                f"CMS_B2G25004_trig_eff_ele_{self.year}" : {
                    "etau" : 1.02,
                    "all":False,
                },
            }
        elif "resolved" in category.name:
            d = {
                f"CMS_scale_met_unclustered_energy_{self.year_period}" : { # not really beneficial at low mass, though at 1TeV is good (though might be from boostedTau). Also up/down should be swapped
                    # "etau" : {
                    #     "dy": 1.05,
                    #     "higgs": 1.05,
                    #     "tt": 1.02 if (resonant_mass is None or resonant_mass<800) else 1.05,
                    #     "ttx": 1.03,
                    #     "vv_v": 1.03,
                    #     "wjets": 1.05,
                    #     "zz_bbtt": 1.05
                    # },
                    # "mutau" : {
                    #     "dy": 1.05,
                    #     "higgs": 1.05,
                    #     "tt": 1.02,
                    #     "ttx": 1.05,
                    #     "vv_v": 1.05,
                    #     "wjets": 1.05,
                    #     "zz_bbtt": 1.05
                    # },
                    # "tautau" : {
                    #     "dy": 1.03,
                    #     "higgs": 1.03,
                    #     "tt": 1.03,
                    #     "ttx": 1.05,
                    #     "vv_v": 1.05,
                    #     "wjets": 1.05,
                    #     "zz_bbtt": 1.05
                    # },
                    "all" : {"smooth":True, "symmetrize":(True if self.year == 2016 else "skip_low_stat_uncert_bin"), "low_stat_uncertainty_threshold":0.015} # MET unclustered has very bad templates so smooth agressively
                },
                f"CMS_res_j_{self.year_period}":{"all" : {"smooth":True, "symmetrize":(True if self.year == 2016 else "skip_low_stat_uncert_bin")}},
                "CMS_scale_j_RelativeBal":{"all" : {"smooth":True, "symmetrize":True if self.year == 2016 else "skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.02}},
                "CMS_scale_j_FlavorQCD":{"all" : {"smooth":True, "symmetrize":"skip_low_stat_uncert_bin"}},
                f"CMS_scale_j_BBEC1_{self.year}":{"all" : {"smooth":True, "symmetrize":True if self.year == 2016 else "skip_low_stat_uncert_bin"}}, # 1.02 if self.year == 2016
                "CMS_scale_j_BBEC1":{"all" : {"smooth":True, "symmetrize":"skip_low_stat_uncert_bin"}},
                "CMS_scale_j_HF":{"all" : {"backgrounds": 1.01, "signals":1.02}}, # also effected by btag reshaping weight
                f"CMS_scale_j_HF_{self.year}":{ "all" : 1.005 }, # also effected by btag reshaping weight
                f"CMS_scale_j_RelativeSample_{self.year}":{"all" : {"smooth":True, "symmetrize":True if self.year == 2016 else "skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.015}},
                f"CMS_scale_j_EC2_{self.year}":{"all" : {"smooth":True, "symmetrize":True if self.year == 2016 else "skip_low_stat_uncert_bin"}}, # 1.02 if self.year == 2016 else
                "CMS_scale_j_EC2": {"all" :  {"smooth":True, "symmetrize":True if self.year == 2016 else "skip_low_stat_uncert_bin"}}, # ( 1.01 if self.year == 2016 else # EC2 JEC is very very small, but for some reason in 2016 the btag reshaping weight induced a ~3% shift in yield in the EC2 varied template (one-sided). SO we replace with lnN for 2016 (it seems JEC dependent SF do not fix the issue)
                f"CMS_scale_j_Absolute":{"all" : {"smooth":True, "symmetrize":True if self.year == 2016 else "skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.015}},
                f"CMS_scale_j_Absolute_{self.year}":{"all" : {"smooth":True, "symmetrize":True if self.year == 2016 else "skip_low_stat_uncert_bin"}},

                f"CMS_scale_e_{self.year}": {
                    "etau" : {
                        "dy" : 1.015,
                        "tt" : 1.01,
                        "all" : 1.015
                    },
                    "all": {"all": False}
                },
                "CMS_res_e" : {
                    "etau" : 1.002,
                    "all": False
                },
                "CMS_eff_e_reco" : {"etau" : 1.005, "all":False},
                "CMS_eff_e_id" : {"etau" :1.015, "all":False},
                "CMS_eff_m_id_total" :{"mutau" : 1.004, "all":False },
                "CMS_eff_m_iso_total" :{"mutau" : 1.004, "all":False },

                f"CMS_scale_t_{self.year}":{
                    "tautau" : {
                        "dy" : 1.04,
                        "tt" : 1.02,
                        "signals" : 1.04,
                        "backgrounds" : 1.04
                    },
                    "all" : {
                        "dy" : 1.02,
                        "tt" : 1.01,
                        "signals" : 1.02,
                        "backgrounds" : 1.02,
                    }
                },
                f"CMS_scale_t_DeepTau2017v2p1_genElectron_{self.year}":{
                    "etau":{
                        "dy": {"smooth":True, "symmetrize":True}, # only one significant (with shape effect)
                        "tt": False,
                        "signals":False,
                        "all":False
                    },
                    "mutau":{
                        "dy":False,
                        "tt":1.002, "tw":1.002,
                        "signals":False,
                        "all":1.001,
                    },
                    "tautau":{
                        "dy":1.001,
                        "tt":1.005,
                        "signals":False,
                        "singlet":1.003, "t_tW_ttX":1.003,
                        "all":1.001,
                    }},
                f"CMS_scale_t_DeepTau2017v2p1_genMuon_{self.year}":{
                    "mutau":{
                        "dy": {"smooth":True, "symmetrize":True}, # only one significant (with shape effect)
                        "signals":False,
                        "all":1.002,
                    },
                    "all":False},
                f"CMS_eff_t_{self.year_period}" : {
                    "tautau": {"all": 1.009},
                    "all" : {"all": 1.017}
                },
                "CMS_eff_t_DeepTau2017v2p1_VSjet_pt_syst_highpT" : {
                    "tautau" : {"all" : 1.015},
                    "all" : {"all" : 1.005}
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_pt_stat_highpT_bin1_{self.year_period}" : {
                    "tautau" : {"all" : 1.005},
                    "all" : {"all" : False}
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_pt_stat_highpT_bin2_{self.year_period}" : {
                    "tautau" : {"all" : 1.005},
                    "all" : {"all" : False}
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_pt_syst_highpT_extrap" : {
                    "tautau" : {"all" : 1.002},
                    "all" : {"all" : False}
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat1_DM0_{self.year_period}" : {
                    "tautau" : {"dy" : 1.006, "signals": 1.008, "all" : 1.002,},
                    "all" : {"dy" : 1.002, "signals": 1.002, "all" : False},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat1_DM1_{self.year_period}" : {
                    "tautau" : {"signals": 1.01, "tt":1.005, "all" : 1.008},
                    "all" : {"dy" : 1.002, "signals": 1.002, "all" : False},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat1_DM10_{self.year_period}" : {
                    "tautau" : { "all" : 1.006},
                    "all" : { "all" : 1.002},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat1_DM11_{self.year_period}" : {
                    "tautau" : { "all" : 1.005},
                    "all" : { "all" : 1.001},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat2_DM0_{self.year_period}" : {
                    "tautau" : { "dy" : 1.012, "signals":1.012, "tt":1.005, "all":1.012},
                    "all" : {"tt":1.002, "all" : 1.004},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat2_DM1_{self.year_period}" : {
                    "tautau" : { "dy" : 1.016, "signals":1.016, "tt":1.011, "all":1.011},
                    "all" : {"all" : 1.006},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat2_DM10_{self.year_period}" : {
                    "tautau" : { "dy" : 1.01, "signals":1.01, "tt":1.006, "all":1.01},
                    "all" : {"all" : 1.004},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_stat2_DM11_{self.year_period}" : {
                    "tautau" : {"all":1.005},
                    "all" : {"all" : 1.001},
                },
                "CMS_eff_t_DeepTau2017v2p1_VSjet_pt_syst_alleras" : {
                    "tautau" : { "dy" : 1.043, "signals":1.043, "tt":1.03, "all":1.03},
                    "all" : {"signals":1.02, "all" : 1.018},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_syst_DM0_{self.year_period}" : {
                    "tautau" : { "dy" : 1.008, "signals":1.009, "tt":1.002, "all":1.005},
                    "all" : {"all" : 1.002},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_syst_DM1_{self.year_period}" : {
                    "tautau" : { "dy" : 1.015 if self.year == 2016 else 1.01, "signals":1.012, "tt":1.008, "all":1.008},
                    "all" : {"all" : 1.005},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_syst_DM10_{self.year_period}" : {
                    "tautau" : { "all" : 1.006},
                    "all" : {"all" : 1.003},
                },
                f"CMS_eff_t_DeepTau2017v2p1_VSjet_dm_syst_DM11_{self.year_period}" : {
                    "tautau" : { "all" : 1.005},
                    "all" : {"all" : 1.003},
                },

                #"CMS_btag_fullShape_hf" : {"all" : {"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.06}},
                
                # "CMS_btag_fullShape_cferr1" : {
                #     "tautau" : {
                #         "all" : {"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.08}
                #     },
                #     "all" : {
                #         "tt" : {"smooth":False},
                #         "all" : {"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.06}
                #     }
                # },
                #"CMS_btag_fullShape_cferr2" : {"all":{"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.04}},
                f"CMS_btag_fullShape_hfstats1_{self.year}" : {"all":{"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.2}},
                f"CMS_btag_fullShape_hfstats2_{self.year}" : {"all":{"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.3}},
                f"CMS_btag_fullShape_lfstats1_{self.year}" : {"all":{"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.2}},
                f"CMS_btag_fullShape_lfstats2_{self.year}" : {"all":{"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.3}},


                f"CMS_eff_j_PUJetID_eff_{self.year_period}" : {"all" : 1.01},
                f"CMS_pileup_13TeV" : {
                    "all":{
                        "dy" : {"smooth":True, "symmetrize":False}, # seems to have a real shape effect
                        "tt" : {"smooth":True, "symmetrize":False},
                        "signals" : {"smooth":True, "symmetrize":False},
                        "all": 1.06
                    }
                },

                f"CMS_B2G25004_trig_eff_ele_{self.year}" : {
                    "etau" : 1.01,
                    "all":False,
                },
            }
        else:
            return False
        
        if "resolved_1b" in category.name:
            d |= {
                "CMS_btag_fullShape_hf" : {"all" : {
                    "dy" : 1.08,
                    "tt" : 1.02,
                    "signals" : 1.02,
                    "tw" : 1.02,
                    "t_tW_ttX" : 1.02,
                    "all" : 1.02,
                }},
                "CMS_btag_fullShape_lf" : {"all" : {
                    "dy" : 1./1.01,
                    "tt" : 1./1.03,
                    "signals" : 1./1.03,
                    "all" : 1./1.02,
                }},
                # "CMS_btag_fullShape_lf": {
                #     "all": {"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.04}
                # },
                "CMS_btag_fullShape_cferr1" : {
                    "all" : 1.04
                },
                "CMS_btag_fullShape_cferr2" : {
                    "all" : 1.03
                },
            }
        elif "resolved_2b" in category.name:
            d |= {
                "CMS_btag_fullShape_hf" : {"all" : {
                    "dy" : 1.06,
                    "tt" : 1.02,
                    "signals" : 1.02,
                    "tw" : 1.03,
                    "ttx" : 1.04,
                    "all" : 1.03,
                }},
                "CMS_btag_fullShape_lf" : {"all" : {
                    "dy" : 1.06,
                    "tt" : 1.07,
                    "signals" : 1.07,
                    "all" : 1.06,
                }},
                # "CMS_btag_fullShape_lf": {
                #     "all" : {"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.10}
                # }
                "CMS_btag_fullShape_cferr1" : {
                    "all" : 1.02
                },
                "CMS_btag_fullShape_cferr2" : {
                    "all" : 1.015
                },
            }
        
        d |= {
            "CMS_l1_ecal_prefiring_2016" : {"all" : 1.01},
            #"CMS_l1_ecal_prefiring_2016postVFP" : {"all" : 1.01},
            "CMS_l1_ecal_prefiring_2017" : {"all" : 1.01},
            "CMS_l1_ecal_prefiring_2018" : {"all" : False},
        }

        if "HPS" in category.name:
            d |= {
                
                f"CMS_B2G25004_trig_eff_mu_{self.year}" : {
                    "mutau" : 1.001,
                    "all":False,
                },
                f"CMS_B2G25004_trig_eff_tau_DM0_{self.year}"  : {
                    "tautau": {
                       "dy": {"smooth":True, "symmetrize":True},
                       "tt": {"smooth":True, "symmetrize":True},
                       "signals": {"smooth":True, "symmetrize":True},
                       "all": 1.03
                    },
                    "all" : 1.002 if self.year != 2016 else False
                },
                f"CMS_B2G25004_trig_eff_tau_DM1_{self.year}"  : {
                    "tautau": {
                       "dy": {"smooth":True, "symmetrize":True},
                       "tt": {"smooth":True, "symmetrize":True},
                       "signals": {"smooth":True, "symmetrize":True},
                       "all": 1.045
                    },
                    "all" : 1.003 if self.year != 2016 else False
                },
                f"CMS_B2G25004_trig_eff_tau_DM10_{self.year}"  : {
                    "tautau": {
                       "dy": {"smooth":True, "symmetrize":True},
                       "tt": {"smooth":True, "symmetrize":True},
                       "signals": {"smooth":True, "symmetrize":True},
                       "all": 1.016
                    },
                    "all" : 1.002 if self.year != 2016 else False
                },
                f"CMS_B2G25004_trig_eff_tau_DM11_{self.year}"  : {
                    "tautau": {
                       "dy": {"smooth":True, "symmetrize":True},
                       "tt": {"smooth":True, "symmetrize":True},
                       "signals": {"smooth":True, "symmetrize":True},
                       "all": 1.007
                    },
                    "all" : 1.001 if self.year != 2016 else False
                },
            }
        
        if "boosted_bb" in category.name:
            d |= {
                f"CMS_B2G25004_Xbbtag_DYlike_pt300To400_{self.year}": {"all":{"signals" : False}},
                f"CMS_B2G25004_Xbbtag_DYlike_ptGt400_{self.year}": {"all":{"signals" : False}},
                f"CMS_B2G25004_Xbbtag_DYlike_ptLt300_{self.year}": {"all":{"signals" : False}},
                f"CMS_B2G25004_Xbbtag_TTlike_pt300To400_{self.year}": {"all":{"signals" : False, "vv_v":False}},
                f"CMS_B2G25004_Xbbtag_TTlike_ptGt400_{self.year}": {"all":{"signals" : False, "vv_v":False}},
                f"CMS_B2G25004_Xbbtag_TTlike_ptLt300_{self.year}": {"all":{"signals" : False, "vv_v":False}},
                "CMS_Xbbtag_comb_total" : {"all":{"backgrounds": False}},
            }

        config_to_use = None
        if syst in d:
            d_curSyst = d[syst]
            for region_key, processes_syst in d_curSyst.items():
                if region_key in ["signals", "backgrounds"]:
                    raise ValueError(category, region, process_name, syst, resonant_mass, d_curSyst)
                if region_key == "all" or region_key in region.name:
                    if isinstance(processes_syst, dict) and process_name in processes_syst:
                        config_to_use = processes_syst[process_name]
                    elif isinstance(processes_syst, dict):
                        if process_name != "qcd":
                            if process_name in processes_syst:
                                config_to_use = processes_syst[process_name]
                            elif "backgrounds" in processes_syst and not self.processes.get(process_name).isSignal:
                                config_to_use = processes_syst["backgrounds"]
                            elif "signals" in processes_syst and self.processes.get(process_name).isSignal:
                                config_to_use = processes_syst["signals"]
                            elif "all" in processes_syst:
                                config_to_use = processes_syst["all"]
                            elif any(x in processes_syst for x in ["smooth", "symmetrize", "log_normal", "disable"]):
                                config_to_use = processes_syst
                    elif isinstance(processes_syst, float) or isinstance(processes_syst, bool):
                        config_to_use = processes_syst
                    else: assert False
                if config_to_use is not None: break
                
            if config_to_use is not None:
                if isinstance(config_to_use, float): config_to_use = str(config_to_use)
                if isinstance(config_to_use, str):
                    return {"log_normal" : config_to_use}
                elif isinstance(config_to_use, bool):
                    assert config_to_use is False
                    return {"disable": True}
                else:
                    assert isinstance(config_to_use, dict)
                    assert any(x in config_to_use for x in ["smooth", "symmetrize", "log_normal", "disable"])
                    return config_to_use
        
        return False
    


    def should_include_process_in_datacard(self, process, category, region):
        if process == "singlet":
            if "boosted_bb" in category.name: return False # single-top is negligible in boosted categories
        if process == "ewk":
            if "boosted_bb" in category.name: return False # EWK (ie VBF Z/W) is small in boosted categories, and has limited MC stat so causes issues in fit
        if process == "ggH_ZZ": # single-H -> ZZ -> 2l2q. Very small everywhere. only in res1b it makes a non-zero contribution. Could be removed altogether
            return "resolved_1b" in category.name and not "tautau" in region.name
        if process == "wjets":
            if "resolved_2b" in category.name and "tautau" in region.name: return False
        return True