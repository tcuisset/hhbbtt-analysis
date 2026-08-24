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
            f"CMS_scale_t_{self.year_period}" : {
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
            f"CMS_scale_j_Absolute_{self.year_period}" : {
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
            f"CMS_scale_j_BBEC1_{self.year_period}" : {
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
            f"CMS_scale_j_RelativeSample_{self.year_period}" : {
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
            f"CMS_scale_j_EC2_{self.year_period}" : { "all" : 1.02 },
            "CMS_scale_j_HF" : { "all" : 1.01 },
            f"CMS_scale_j_HF_{self.year_period}" : { "all" :  1.005 },
            f"CMS_res_j_{self.year_period}" : {"all" : 1.05}, # TODO to check for all masses and also for boosted HPS

            f"CMS_scale_e_{self.year_period}" :{"all" : 1.01 },
            "CMS_res_e" :{"all" : 1.005 },
            "CMS_eff_e_reco" : {"etau" : {"all":1.005}, "all":False},
            "CMS_eff_e_id" : {"etau" : {"all":1.02}, "all":False},
            "CMS_eff_m_id" :{"all" : 1.004 },
            "CMS_eff_m_iso" :{"all" : 1.004 },

            f"CMS_pileup_{self.year}" : {"all":{
                "dy" : 1.04,
                "tt" : 1.04,
                "signals" : 1.03,
                "all" : 1.04
            }},
            f"CMS_eff_j_PUJET_id_{self.year}" : {"all" : 1.01},
            
            "QCDscale_VV" : {"all" : {
                "vv_v" : 1.30
            }},
            "QCDscale_t" : {"all" : {"t_tW_ttX":1.25}},
            "QCDscale_others" : {"all" : {"others":1.3}},
        }
    elif "boosted_bb_HPSTau" in category.name:
        d = {
            f"CMS_scale_t_{self.year_period}" : {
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
                    "zz_sl_signal": 1.04,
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
                    "zz_sl_signal": 1.04,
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
                    "zz_sl_signal": 1.07,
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
            f"CMS_scale_j_Absolute_{self.year_period}" : {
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
            f"CMS_scale_j_BBEC1_{self.year_period}" : {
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
            f"CMS_scale_j_RelativeSample_{self.year_period}" : {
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
            f"CMS_scale_j_EC2_{self.year_period}" : { "all" : 1.02 },
            "CMS_scale_j_HF" : { "all" : 1.01 },
            f"CMS_scale_j_HF_{self.year_period}" : { "all" : 1.005 },
            f"CMS_res_j_{self.year_period}" : {"all" : 1.02},

            f"CMS_scale_e_{self.year_period}" :{"etau" : 1.01, "all":False},
            "CMS_res_e" :{"etau" : 1.005, "all":False},

            "CMS_eff_e_reco" : {"etau" : 1.005, "all":False},
            "CMS_eff_e_id" : {"etau" :1.015, "all":False},
            "CMS_eff_m_id" :{"mutau" : 1.004, "all":False },
            "CMS_eff_m_iso" :{"mutau" : 1.004, "all":False },

            "CMS_eff_t_high_pt":{"all": {"signals": 1.03}},
            f"CMS_scale_t_eFake_{self.year}":{"etau":{"all": 1.02}, "all":False},
            f"CMS_scale_t_muFake_{self.year}":{"mutau":{"all": 1.005}, "all":False},

            "CMS_btag_lf": {"backgrounds": 1.04, "signals": 1.05},
            "CMS_btag_hf": {
                "mutau" : {"all": 1.04},
                "all" : {"tt": 1.02, "all":1.04}
            },
            "CMS_btag_cferr1" : {"all" : {
                "tt" : 1.12,
                "all": 1.07
            }},
            "CMS_btag_cferr2" : {"all" : {
                "tt" : 1.07,
                "all": 1.04
            }},

            f"CMS_eff_j_PUJET_id_{self.year}" : {"all" : 1.01},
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
            f"CMS_scale_j_BBEC1_{self.year_period}":{"all" : {"smooth":True, "symmetrize":True if self.year == 2016 else "skip_low_stat_uncert_bin"}}, # 1.02 if self.year == 2016
            "CMS_scale_j_BBEC1":{"all" : {"smooth":True, "symmetrize":"skip_low_stat_uncert_bin"}},
            "CMS_scale_j_HF":{"all" : {"backgrounds": 1.01, "signals":1.02}}, # also effected by btag reshaping weight
            f"CMS_scale_j_HF_{self.year_period}":{ "all" : 1.005 }, # also effected by btag reshaping weight
            f"CMS_scale_j_RelativeSample_{self.year_period}":{"all" : {"smooth":True, "symmetrize":True if self.year == 2016 else "skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.015}},
            f"CMS_scale_j_EC2_{self.year_period}":{"all" : {"smooth":True, "symmetrize":True if self.year == 2016 else "skip_low_stat_uncert_bin"}}, # 1.02 if self.year == 2016 else
            "CMS_scale_j_EC2": {"all" :  {"smooth":True, "symmetrize":True if self.year == 2016 else "skip_low_stat_uncert_bin"}}, # ( 1.01 if self.year == 2016 else # EC2 JEC is very very small, but for some reason in 2016 the btag reshaping weight induced a ~3% shift in yield in the EC2 varied template (one-sided). SO we replace with lnN for 2016 (it seems JEC dependent SF do not fix the issue)
            f"CMS_scale_j_Absolute":{"all" : {"smooth":True, "symmetrize":True if self.year == 2016 else "skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.015}},
            f"CMS_scale_j_Absolute_{self.year_period}":{"all" : {"smooth":True, "symmetrize":True if self.year == 2016 else "skip_low_stat_uncert_bin"}},

            f"CMS_scale_e_{self.year_period}": {
                "etau" : {
                    "dy" : 1.015,
                    "tt" : 1.01,
                    "all" : 1.015
                }
            },
            "CMS_eff_e_reco" : {"etau" : 1.005, "all":False},
            "CMS_eff_e_id" : {"etau" :1.015, "all":False},
            "CMS_eff_m_id" :{"mutau" : 1.004, "all":False },
            "CMS_eff_m_iso" :{"mutau" : 1.004, "all":False },

            f"CMS_scale_t_{self.year_period}":{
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

            #"CMS_btag_hf" : {"all" : {"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.06}},
            
            # "CMS_btag_cferr1" : {
            #     "tautau" : {
            #         "all" : {"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.08}
            #     },
            #     "all" : {
            #         "tt" : {"smooth":False},
            #         "all" : {"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.06}
            #     }
            # },
            #"CMS_btag_cferr2" : {"all":{"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.04}},

            f"CMS_eff_j_PUJET_id_{self.year}" : {"all" : 1.01},
        }
    else:
        return False
    
    if "resolved_1b" in category.name:
        d |= {
            "CMS_btag_hf" : {"all" : {
                "dy" : 1.08,
                "tt" : 1.02,
                "signals" : 1.02,
                "tw" : 1.02,
                "t_tW_ttX" : 1.02,
                "all" : 1.02,
            }},
            "CMS_btag_lf" : {"all" : {
                "dy" : 1./1.01,
                "tt" : 1./1.03,
                "signals" : 1./1.03,
                "all" : 1./1.02,
            }},
            # "CMS_btag_lf": {
            #     "all": {"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.04}
            # },
            "CMS_btag_cferr1" : {
                "all" : 1.04
            },
            "CMS_btag_cferr2" : {
                "all" : 1.03
            },
        }
    elif "resolved_2b" in category.name:
        d |= {
            "CMS_btag_hf" : {"all" : {
                "dy" : 1.06,
                "tt" : 1.02,
                "signals" : 1.02,
                "tw" : 1.03,
                "ttx" : 1.04,
                "all" : 1.03,
            }},
            "CMS_btag_lf" : {"all" : {
                "dy" : 1.06,
                "tt" : 1.07,
                "signals" : 1.07,
                "all" : 1.06,
            }},
            # "CMS_btag_lf": {
            #     "all" : {"smooth":True, "symmetrize":"skip_low_stat_uncert_bin", "low_stat_uncertainty_threshold":0.10}
            # }
            "CMS_btag_cferr1" : {
                "all" : 1.02
            },
            "CMS_btag_cferr2" : {
                "all" : 1.015
            },
        }
    
    d |= {
        "CMS_l1_ecal_prefiring_2016preVFP" : {"all" : 1.01},
        "CMS_l1_ecal_prefiring_2016postVFP" : {"all" : 1.01},
        "CMS_l1_ecal_prefiring_2017" : {"all" : 1.01},
        "CMS_l1_ecal_prefiring_2018" : {"all" : False},
    }

    config_to_use = None
    if syst in d:
        d_curSyst = d[syst]
        for region_key, processes_syst in d_curSyst.items():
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
                        elif any(x in processes_syst for x in ["smooth", "symmetrize", "log_normal"]):
                            config_to_use = processes_syst
                elif isinstance(processes_syst, float) or isinstance(processes_syst, bool):
                    config_to_use = processes_syst
                else: assert False
            if config_to_use: break
            
        if config_to_use:
            if isinstance(config_to_use, float): config_to_use = str(config_to_use)
            if isinstance(config_to_use, str):
                return {"log_normal" : config_to_use}
            elif isinstance(config_to_use, bool):
                assert config_to_use is False
                return {"disable": True}
            else:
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