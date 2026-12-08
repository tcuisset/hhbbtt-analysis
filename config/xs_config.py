# unit is pb
# 
# Finding cross-sections :
# - XSDB
# - https://twiki.cern.ch/twiki/bin/viewauth/CMS/StandardModelCrossSectionsat13TeV
# - https://twiki.cern.ch/twiki/bin/view/LHCPhysics/TtbarNNLO
# - https://twiki.cern.ch/twiki/bin/view/LHCPhysics/SingleTopRefXsec
# - https://twiki.cern.ch/twiki/bin/view/LHCPhysics/SingleTopNNLORef
# - https://twiki.cern.ch/twiki/bin/view/LHCPhysics/HiggsXSBR
# - https://twiki.cern.ch/twiki/bin/view/LHCPhysics/CERNYellowReportPageAt13TeV
# - https://e-publishing.cern.ch/index.php/CYRM/issue/view/32/3

# Useful branching ratios :

#  - B.R.(Z->ee) = 0.033632
#  - B.R.(Z->mm) = 0.033662
#  - B.R.(Z->tt) = 0.033696
#  - B.R.(Z->bb) = 0.1512
#  - B.R.(Z->qq) = 0.699

#  - B.R.(H->tt) = 0.06
#  - B.R.(H->bb) = 0.53

cross_section_dict = {

    ####################################################################
    ###################### SM ZZ->bbtautau #############################
    ####################################################################

    # ---> ZZTo2Q2L_mllmin4p0_TuneCP5_13TeV-amcatnloFXFX-pythia8 
    # Infos : https://indico.cern.ch/event/439995/contributions/1094416/attachments/1143460/1638648/diboson_final.pdf and https://cms-talk.web.cern.ch/t/question-about-cross-sections-of-zz-samples/18780/2
    # Theory : 
    #           - 16.91 +3.2% -2.4% pb (NNLO) from https://arxiv.org/pdf/1405.2219
    #           - 16.523 (inclusive, NLO, MCFM) from https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=HIG%2DRunIIWinter15GS%2D00166-,3.22,-NLO%2C%20up%20to though it points to ZZ incl XSDB which says 10.16
    #           - 15.46 (Z->mumu, Z->ee, NLO, mll>1) from https://twiki.cern.ch/twiki/bin/viewauth/CMS/StandardModelCrossSectionsat13TeV s(ZZ) = 0.0349 / (0.0336*0.0336*2) = 15.46

    # "zz_sl":          3.22,                     # https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=HIG%2DRunIIWinter15GS%2D00166-,3.22,-NLO%2C%20up%20to
    # "zz_sl":          3.676,                    # XSDB unknown
    # "zz_sl":          5.52,                     # AN
    
    #"zz_sl":            2.389,                    # = 16.91 * 0.699 * (0.033696 + 0.033662 + 0.033696) * 2 || (sigma(pp->ZZ) from theory) * BR(Z->qq) * BR(Z->ll) * 2 https://arxiv.org/pdf/1405.2219

    # not including the ZH & Z/gamma continuum contribution, NEEDS TO be normalized applying genfilter on denominator
    "zz_sl_signal":     0.172,                    # = 16.91 * 0.1512 * 0.033696 * 2 || (sigma(pp->ZZ) from theory) * BR(Z->bb) * BR(Z->tt) * 2 https://arxiv.org/pdf/1405.2219

    # NLO gg->ZZ reference: https://arxiv.org/abs/1509.06734, Eq. (16).
    # 5.1(4) fb is for e+e-mu+mu-, BOTH dilepton masses in [60,120] GeV,
    # not inclusive ZZ. Convert in the narrow-width approximation to bbtautau:
    # sigma(ggZZ) ~= 2.253 pb; sigma(bbtautau) ~= 0.02295 pb.
    # This is an NLO-normalized LO+PS shape, not a differential NLO prediction.
    # Production enforces one Z->bb and one Z->tautau (fragment.py);
    # the framework denominator must retain those Pythia-decayed events.
    "ggZZ": (5.1e-3 / (2 * 0.033632 * 0.033662)) * (2 * 0.1512 * 0.033696),
    
    # zz->bbtautau with LHE filter Zpt>200 : filter efficiency=(937.823) / (53064.4) = 1.767e-02 +- 6.259e-04, xs=4.658e-03 +- 1.653e-04 pb
    "zz_bbtt_vptFilter": 4.658e-03, # to be cross-checked

    # includes ZZ on shell to not-bbtautau, ZZ/gamma continuum to anything (bbtt or otherwise). Does NOT include ZH (that is included by ZH samples)
    "zz_sl" : 3.676,
    #"zz_sl_background": 3.676, # from XSDB, NO RUN of filter on denominator
    # "zz_sl_background": 2.217,                    # = 2.389 - 0.172 (subtraction of theory XS, would only work without the continuum)

    ####################################################################
    ###################### SM Z->bb,H->tautau ##########################
    ####################################################################
    # TODO remove ggZH from these values
    # ZH cross sections :
    # H, Z->ll : 29.82 (theory, CYRM) where l is one lepton
    # ZH inclusive : 29.82 / 0.0336 = 887.5 fb (https://e-publishing.cern.ch/index.php/CYRM/issue/view/32)

    # ---> ZHToTauTau_M125_CP5_13TeV-powheg-pythia8
    # Infos : H->tt decay is done with Pythia, so the branching ratio is not accounted for in XSDB
    # Theory : 
    #           - 0.9 +3.8% -3.1% (NLO) from https://e-publishing.cern.ch/index.php/CYRM/issue/view/32 (ZH inclusive)
    # XSDB : 0.7891

    # "zh_htt":         0.0554,                   # AN
    # "zh_htt":         0.047346,                 # = 0.7891 * 0.06 || (sigma(pp->ZH) from XSDB NLO) * BR(H->tt)
    "zh_htt":           0.055,                    # = (29.82/0.0336) * 0.0624 || (sigma(pp->ZH) from theory) * BR(H->tautau) https://e-publishing.cern.ch/index.php/CYRM/issue/view/32
    
    "zh_zbb_htt_signal":        0.00837,          # = (29.82/0.0336) * 0.0624 * 0.1512 || (sigma(pp->ZH) from theory) * BR(H->tautau) * BR(Z->bb) https://e-publishing.cern.ch/index.php/CYRM/issue/view/32
    "zh_zbb_htt_background":    0.0470,           # = (29.82/0.0336) * 0.0624 * (1-0.1512)

    ####################################################################
    ###################### SM Z->tautau,H->bb ##########################
    ####################################################################

    # ---> ZH_HToBB_ZToLL_M-125_TuneCP5_13TeV-powheg-pythia8
    # Infos : H->bb decay is done with Pythia, so the branching ratio is not accounted for in XSDB

    # XSDB 0.07977	but H->bb decay done with Pythia so *BR(H->bb)=0.53  -> 0.0423
    # "zh_hbb_zll":     0.052,                    # AN
    # "zh_hbb_zll":     0.042,                    # = 0.07977 * 0.53 || (sigma(pp->ZH) from XSDB NLO) * BR(H->bb)
    "zh_hbb_zll":       0.0482,                   # = 0.9 * (0.033696 + 0.033662 + 0.033696) * 0.53 || (sigma(pp->ZH) from theory) * BR(Z->ll) * BR(H->bb) https://e-publishing.cern.ch/index.php/CYRM/issue/view/32

    "zh_ztt_hbb_signal":        0.0161,           # = 0.9 * 0.033696 * 0.53 || (sigma(pp->ZH) from theory) * BR(Z->tt) * BR(H->bb) https://e-publishing.cern.ch/index.php/CYRM/issue/view/32
    "zh_ztt_hbb_background":    0.0321,           # = 0.0482 - 0.0161
    "zh_ztt_hbb_vptFilter":    2296/15000*0.0161, # very very approximate estimation : 15k evts requested from Powheg, 2296 arrived at Pythia (this is ignoring any matching inefficiency !!!)

    # ggZH_HToBB_ZToLL : ggZH_HToBB_ZToLL_M-125_TuneCP5_13TeV-powheg-pythia8 (Powheg ggZH, Z->inclusive leptons, H undecayed.   Pythia decay H->bb)
    # NLO+NLL QCD with exact-mt NLO matching, 13 TeV = 0.13095 pb:
    # https://arxiv.org/abs/2605.24131, Table 3 (2026 resummation result).
    # Updated LHCHWG fixed-order NLO is 0.1184 pb (mH=125 GeV):
    # https://arxiv.org/abs/2508.09905, Table 1. Keep as a comparison in studies.
    # H->bb is forced in Pythia: include BR(H->bb)=0.5824 (YR4).
    # Z->ll includes e, mu AND tau; do not apply a second tau BR in plots.
    # NB : ZH production has two distinct sources of gg→ZH: 1) a genuine NNLO contribution to what called “Drell-Yan-like”, where ZH is accompanied by two-parton radiation, gg→HZ+qqbar. 2) top- and bottom-loop induced contribution without any additional partons in the final state.
    # Previous XSDB normalization was 0.006954 pb.
    "ggZH_HToBB_ZToLL" : 0.13095 * 0.5824 * (0.033632 + 0.033662 + 0.033696),
    # NLO+NLL QCD scale +19.5%/-15.6%. This is a total-rate normalization;
    # the POWHEG LO sample does not acquire NLO+NLL differential accuracy.

    ####################################################################
    ###################### Resonant Signals ############################
    ####################################################################

    # Assuming cross-section of Z'->ZH and X->ZZ = 1 pb
    # Infos : BR(Z'->ZH) ~ 0.47 in HVT model B (actually Z' mass-dependent) extracted from plot in B2G-23-008
    # Infos : BR(R->ZZ) = 0.47 for mass = 1TeV (lambda 3TeV, krpi 35), sigma(pp->R) * BR(ZZ) = 0.12 pb + (from B2G) sigma(pp->R)=0.256 pb -> BR(R->ZZ)=0.47
    # Infos : BR(R->ZZ) = 0.00064 for mass = 3TeV

    "ZprimeToZH_ZToBB_HToTauTau" : 0.0091,        # = 1 * 0.1512 * 0.06 || sigma(Z'->ZH) * BR(Z->bb) * BR(H->tt) 
    "ZprimeToZH_ZToTauTau_HToBB" : 0.0179,        # = 1 * 0.033696 * 0.53 || sigma(Z'->ZH) * BR(Z->tt) * BR(H->bb) 
    # WARNING this is actually not used for ZZ resonant, hardcoded to 1 in dataset definitions........
    #"GluGluToXToZZTo2B2Tau":       0.0101,        # = 1 * 0.1512 * 0.033696 * 2 || sigma(X->ZZ) * BR(Z->bb) * BR(Z->tt) 

    ####################################################################
    ######################### Backgrounds ##############################
    ####################################################################

    "wjets_FXFX":       61526.7,                  # theory (XSDB 67350.0 or 66680.0)
    "wjets_FXFX_0j":    52780.0/64888.0*61526.7,  # CMSDAS
    "wjets_FXFX_1j":    8832.0/64888.0*61526.7,   # CMSDAS
    "wjets_FXFX_2j":    3276.0/64888.0*61526.7,   # CMSDAS

    "wjets_MLM":        61526.7,                  # NNLO Inclusive W prod * BR(W->muon+neutrino) = 20508.9 : x3 (electron, muon, tau) to get WToLNu https://twiki.cern.ch/twiki/bin/viewauth/CMS/StandardModelCrossSectionsat13TeV#:~:text=l%CE%BD%2C%20l%3D%CE%BC-,20508.9,-%2B165.7%20%2D88.2%20(%C2%B1%20770.9
    "wjets_MLM_1j":     9024.0,                   # CMSDAS
    "wjets_MLM_2j":     2832.0,                   # CMSDAS
    "wjets_MLM_3j":     820.7,                    # CMSDAS
    "wjets_MLM_4j":     385.5,                    # CMSDAS
    "wjets_ht1":        1283.0 * 61526.7 / 53870, # (xsdb) rescaled:
    "wjets_ht2":        1244.0 * 61526.7 / 53870, # LO * NNLO(incl)/LO(incl) : NNLO inclusive xs=61526.7 , LO inclusive xs=53870 (XSDB) , kfactor LO->NNLO = 61526.7 / 53870 = 1.14
    "wjets_ht3":        337.8 * 61526.7 / 53870,  # LO * NNLO(incl)/LO(incl) : NNLO inclusive xs=61526.7 , LO inclusive xs=53870 (XSDB) , kfactor LO->NNLO = 61526.7 / 53870 = 1.14
    "wjets_ht4":        44.93 * 61526.7 / 53870,  # LO * NNLO(incl)/LO(incl) : NNLO inclusive xs=61526.7 , LO inclusive xs=53870 (XSDB) , kfactor LO->NNLO = 61526.7 / 53870 = 1.14
    "wjets_ht5":        11.19 * 61526.7 / 53870,  # LO * NNLO(incl)/LO(incl) : NNLO inclusive xs=61526.7 , LO inclusive xs=53870 (XSDB) , kfactor LO->NNLO = 61526.7 / 53870 = 1.14
    "wjets_ht6":        4.926 * 61526.7 / 53870,  # LO * NNLO(incl)/LO(incl) : NNLO inclusive xs=61526.7 , LO inclusive xs=53870 (XSDB) , kfactor LO->NNLO = 61526.7 / 53870 = 1.14
    "wjets_ht7":        1.152 * 61526.7 / 53870,  # LO * NNLO(incl)/LO(incl) : NNLO inclusive xs=61526.7 , LO inclusive xs=53870 (XSDB) , kfactor LO->NNLO = 61526.7 / 53870 = 1.14
    "wjets_ht8":        0.02646 * 61526.7 / 53870,# LO * NNLO(incl)/LO(incl) : NNLO inclusive xs=61526.7 , LO inclusive xs=53870 (XSDB) , kfactor LO->NNLO = 61526.7 / 53870 = 1.14

    # https://twiki.cern.ch/twiki/bin/viewauth/CMS/StandardModelCrossSectionsat13TeV (from https://indico.cern.ch/event/841566/contributions/3565385/attachments/1914850/3185933/Drell-Yan_jets_crosssection_September2019_update.pdf)
    # has theory computation Z->mumu + jets 2025.74 pb ±2% (scale) ie 6077.22 pb (Z->ll)
    # XSDB : 6424.0
    # k-factor = (2025.74*3/6424.0) = 0.9460
    "dy":               0.9460 * 6424.0,                   # XSDB : TODO use value from https://twiki.cern.ch/twiki/bin/viewauth/CMS/StandardModelCrossSectionsat13TeV maybe ?
    "dy_ptz1":          0.9460 * 1485.0,                   # XSDB (NB : these XS are not actually used ! only the inclusive one is used, then stitching weights include the "differential" effect)
    "dy_ptz2":          0.9460 * 397.4,                    # XSDB
    "dy_ptz3":          0.9460 * 97.2,                     # XSDB
    "dy_ptz4":          0.9460 * 3.701,                    # XSDB
    "dy_ptz5":          0.9460 * 0.5086,                   # XSDB
    "dy_ptz6":          0.9460 * 0.040981055,              # XSDB
    "dy_0j":            0.9460 * 5090.0,                   # XSDB
    "dy_1j":            0.9460 * 983.5,                    # XSDB
    "dy_2j":            0.9460 * 353.6,                    # XSDB

    "ewk_z":            6.215,                    # XSDB LO (checked with Giacomo)
    "ewk_wplus":        39.05,                    # XSDB LO
    "ewk_wminus":       32.05,                    # XSDB LO

    # XSDB from genxsec shows way higher xs but then there is weird Pythia filter to remove ttZ/gamma overlap
    # taken from https://twiki.cern.ch/twiki/bin/view/LHCPhysics/TtbarNNLO ?
    # recommended ttbar xs is 833.9	+20.5-30.0(scale)	± 21.0(pdf/alphaS)	-22.5 +23.2(top mass, not to be used)
    # |Fully leptonic (pb) | Semi-leptonic (pb) | Fully hadronic (pb)| = | 88.51 | 366.45 | 378.93 | 
    "tt_dl":            88.29,                    # XSDB NNLO (from theory) +4.8%-6.1% this and following are not fully up to date but close enough
    "tt_sl":            365.34,                   # XSDB NNLO (from theory) +4.8%-6.1% 
    "tt_fh":            377.96,                   # XSDB NNLO (from theory) +4.8%-6.1%	

    "st_tw_antitop":    35.85,                    # 0.5 * https://twiki.cern.ch/twiki/bin/view/LHCPhysics/SingleTopRefXsec#:~:text=a2-,71.7,-%2B1.326 (XSDB 34.97 or 32.51)
    "st_tw_top":        35.85,                    # 0.5 * https://twiki.cern.ch/twiki/bin/view/LHCPhysics/SingleTopRefXsec#:~:text=a2-,71.7,-%2B1.326 (XSDB 34.91 or 32.45	)
    "st_antitop":       80.0,                     # NNLO theory https://twiki.cern.ch/twiki/bin/view/LHCPhysics/SingleTopNNLORef#Single_top_quark_t_channel_cross (XSDB 69.09 or 67.93 Powheg NLO : TODO why is there significant difference ?)
    "st_top":           134.2,                    # NNLO theory https://twiki.cern.ch/twiki/bin/view/LHCPhysics/SingleTopRefXsec#:~:text=top-,136.02,-%2B4.09%20%2D2.92 (XSDB 115.3 or 113.4)

    "zz_dl":            1.2564,                   # 9 * 4 * https://twiki.cern.ch/twiki/bin/viewauth/CMS/StandardModelCrossSectionsat13TeV#:~:text=%CE%BC%CE%BC%20Z%20%E2%86%92%20ee-,0.0349,-%C2%B1%200.0011%20(%C2%B1%200.0016) 
    # "zz_dl":          1.26,                     # AN 
    # "zz_dl":          1.325,                    # XSDB NLO
    # "zz_dl":          1.212,                    # https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#W_jets:~:text=SMP%2DRunIISpring15DR74%2D00026-,1.212,-NLO%2C%20up%20to
    # "zz_dl":          1.204,                    # https://xsdb-temp.app.cern.ch/?searchQuery=DAS=ZZTo4L_13TeV-amcatnloFXFX-pythia8

    "zz_fh":            3.262,                    # XSDB unknown (NLO probably)

    "zz_lnu":           0.564,                    # AN and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=XXX-,0.564,-NLO
    # "zz_lnu":         0.6008,                   # XSDB

    "zz_qnu":           4.04,                     # https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=HIG%2DRunIIWinter15wmLHE%2D00099-,4.04,-NLO%2C%20up%20to
    # "zz_qnu":         4.07,                     # AN
    # "zz_qnu":         4.033,                    # XSDB unknown

    "wz_lllnu":         5.26,                     # https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=SMP%2DRunIISpring15DR74%2D00024-,5.26,-NLO%2C%20up%20to
    # "wz_lllnu":       4.43,                     # AN
    # "wz_lllnu":       5.052,                    # XSDB unknown

    "wz_lnuqq":         10.71,                    # AN and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=HIG%2DRunIISpring15DR74%2D00155-,10.71,-NLO%2C%20up%20to
    # "wz_lnuqq":       9.119,                    # XSDB unknown

    "wz_lnubb":         2.519,                    # running GenXSecAnalyzer by hand (checked is compatible with wz_lnuqq with qq!=bb)

    "wz_lnununu":       3.033,                    # https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=SUS%2DRunIISpring15MiniAODv2%2D00044-,3.033e,-%2B00%20%2B%2D%202.060e%2D02
    # "wz_lnununu":     3.414,                    # XSDB unknown

    "wz_llqq":          5.595,                    # AN and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=HIG%2DRunIIWinter15wmLHE%2D00095-,5.595,-NLO%2C%20up%20to
    # "wz_llqq":        6.565,                    # XSDB unknown

    "ww_llnunu":        12.178,                   # AN and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=HIG%2DRunIISpring15DR74%2D00113-,12.178,-NNLO
    # "ww_llnunu":      10.48,                    # XSDB NLO

    "ww_lnuqq":         49.997,                   # AN and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=HIG%2DRunIISpring15DR74%2D00169-,49.997,-NNLO
    # "ww_lnuqq":       51.65,                    # XSDB unknown

    "ww_qqqq":          51.723,                   # AN and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=HIG%2DRunIISpring15DR74%2D00114-,51.723,-NNLO
    # "ww_qqqq":        51.03,                    # XSDB unknown

    "zzz":              0.01398,                  # XSDB unknown and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=SUS%2DRunIIWinter15wmLHE%2D00058-,0.01398,-pb
    # "zzz":            0.0147,                   # AN

    "wzz":              0.05565,                  # XSDB unknown and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=NLO-,WZZ,-/WZZ_TuneCUETP8M1_13TeV%2Damcatnlo%2Dpythia8
    # "wzz":            0.057,                    # AN

    "www":              0.2086,                   # XSDB unknown and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=SUS%2DRunIISummer15GS%2D00151-,0.2086,-pb
    # "www":            0.209,                    # AN

    "wwz":              0.1651,                   # XSDB unknown and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=SUS%2DRunIIWinter15wmLHE%2D00059-,0.1651,-pb
    # "wwz":            0.168,                    # AN

    "ttw_lnu":          0.2043,                   # AN and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=SUS%2DRunIISpring15DR74%2D00048-,0.2043,-%C2%B1%200.0020
    # "ttw_lnu":        0.2149,                   # XSDB unknown

    "ttw_qq":           0.4062,                   # AN and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=SUS%2DRunIISpring15DR74%2D00068-,0.4062,-%C2%B1%200.0021
    # "ttw_qq":         0.4316,                   # XSDB unknown
    
    "ttww":             0.006979,                 # XSDB LO
    # "ttww":           0.00698,                  # AN

    "ttwz":             0.002441,                 # AN and XSDB LO

    "ttwh":             0.001141,                 # XSDB LO
    # "ttwh":           0.00158,                  # AN

    "ttzh":             0.00113,                  # XSDB LO
    # "ttzh":           0.00154,                  # AN

    "ttz_llnunu":       0.2529,                   # AN and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=27%25%20neg%20weights)-,TTZ(llnunu),-/TTZToLLNuNu_M%2D10_TuneCUETP8M1_13TeV%2Damcatnlo
    # "ttz_llnunu":     0.2432,                   # XSDB unknown

    "ttz_qq":           0.5297,                   # AN and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=SUS%2DRunIISpring15DR74%2D00037-,0.5297,-%C2%B1%200.0008
    "ttz_qq":           0.5104,                   # XSDB unknown
    
    "ttzz":             0.001386,                 # AN and XSDB LO

    # "zh_hbb_zqq":     0.5612,                   # XSDB NLO
    # # "zh_hbb_zqq":   0.36,                     # AN

    # WH from theory : xs(pp->WH)=1.362pb (+-~2%), xs(pp->W^- H, W->lnu)=0.0593, xs(W^+ H, W->lnu)=0.094 BR(H->tautau)=0.0622
    # W+H is thus : 1.362 * (0.0593)/(0.0593+0.094) * 0.0622 = 0.033
    "wminush_htt":      0.033,                   # XSDB NLO gives 0.5412 which is the W^+ H cross-section without Htautau BR
    # "wminush_htt":    0.0334,                   # AN

    "wplush_htt":       0.0519,                    # XSDB NLO gives 0.867, 1.362 * (0.094)/(0.0593+0.094) * 0.0622 = 0.0519
    # "wplush_htt":     0.05268,                  # AN

    # "vbf_htt":        3.748,                    # https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#Diboson:~:text=1478412-,3.748,-x%200.0632
    # # "vbf_htt":      3.861,                    # XSDB NLO
    # # "vbf_htt":      0.237,                    # AN

    "tth_bb":           0.2953,                   # AN and https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#ttH:~:text=pb%20*%205.77E%2D01%20%3D-,0.2934,-pb
    # "tth_bb":         0.5269,                   # XSDB NLO
    "tth_nonbb":        0.2151,

    "tth_tautau":       0.0321,                   # https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#ttH:~:text=pb%20*%206.32E%2D02%20%3D-,0.0321,-pb
    # "tth_tautau":     0.5269,                   # XSDB NLO
    # "tth_tautau":     0.031805,                 # AN

    # "tth_nonbb":      0.2151,                   # https://twiki.cern.ch/twiki/bin/view/CMS/SummaryTable1G25ns#ttH:~:text=1%20%2D%205.77E%2D01)%20%3D-,0.2151,-pb
    # # "tth_nonbb":    0.5638,                   # XSDB NLO
    # # "tth_nonbb":    0.17996,                  # AN

    "ggH_ZZ":           0.19,                    # XSDB NLO says 28.87, does not include Higgs decay (cross-check : ggH=48pb, BR(H->ZZ)=0.028, BR(ZZ->2L2Q)=0.1*0.70*2, total=48*0.028*0.1*0.7*2=0.19pb)
    "ggH_bb":           28,

    # Theory : xs(gg->HH)=30.77fb (=0.0308pb)
    # BR(HH->bbtautau) = 0.073
    # total 0.0022484
    # XSDB : 0.01313 but does not include bbtautau BR ->0.000949299
    #"ggf_sm":           0.01313,                  # XSDB LO wrong because does not include bbtautau BR
    "ggf_sm":         0.002268,                 # KLUB

    # "vbf_sm":         0.001726,


    # DNN training and other special samples
    # ttbar HT binned : from XSDB
    "tt_ht600":         1.402,
    "tt_ht800":         0.5581,
    "tt_ht1200":        0.09876,
    "tt_ht2500":        0.001124,

    "qcd_ht300":        323800, # taken from HHbbtt boosted Wisconsin AN which seems to be from XSDB
    "qcd_ht500":        30280,
    "qcd_ht700":        6392,
    "qcd_ht1000":       1118,
    "qcd_ht1500":       108.9,
    "qcd_ht2000":       21.93, # https://xsecdb-xsdb-official.app.cern.ch/xsdb/?columns=67108863&currentPage=0&pageSize=10&searchQuery=DAS%3DQCD_HT2000toInf_TuneCP5_13TeV-madgraphMLM-pythia8

    # glugluHH xs = 31fb inclusive at NNLO
    # ggHH_bbVV
    #This sample is POWHEG HH (undecayed H), Pythia filter (enable H->bb, H->ZZ, H->WW) with resonance decay filter (W,Z,H allow to decay a subset (?) of  2*bquarks + 4*light quarks). So allowe decays are H->bb & H->(WW/ZZ)->4q
    # H->bb : 0.58, H->WW : 0.22, H->ZZ : 0.027
    # W->qq : 0.67, Z->qq : 
    # approx xs = ggHH * (H->bb) * (H->WW) * (W->qq)**2
    # = 0.031 * 0.58 * 0.22 * (0.67**2)
    "ggHH_bbVV" : 0.0017 , # (XSDB says 0.02669) 

    # WminusH_HToBB_WToLNu_M-125_TuneCP5_13TeV-powheg-pythia8 XSDB:0.177	
    # Poweg WH with W leptonic decay, H undecayed. Pythia H->bb
    # xs WminusH : 0.5282pb, xs WminusH pp-> lnuH : 0.0593 (single lepton, *3 for incl. leptons)
    # 0.0593 * 3 * 0.58 = 0.103
    "wminush_hbb_wlnu" : 0.103,

    # XSDB : 0.3675
    "wminush_hbb_wqq" : 0.3675*0.58,

}
