import sys,os,pathlib

def GetYear(year):
    if '2016_HIPM' in year: return '2016_HIPM'
    elif '2016' in year: return '2016'
    elif '2017' in year: return '2017'
    elif '2018' in year: return '2018'
    else: sys.exit(f'Year {year} not valid')

def GetCat(cat):
    if 'resolved_1b' in cat: return 'resolved_1b'
    elif 'resolved_2b' in cat: return 'resolved_2b'
    elif 'boosted_bb_HPSTau' in cat: return 'boosted_bb'
    elif 'boosted_bb_boostedTau' in cat: return 'boosted_bb_boostedTau'

def GetProc(proc):
    if proc == 'ZZ': return 'ZZbbtt'
    else: return proc

'''

python3 CopyPlots.py --proc ZbbHtt --prod prod_250315 --var dnn_ZHbbtt_500bv 
python3 CopyPlots.py --proc ZttHbb --prod prod_250315 --var dnn_ZHbbtt_500bv 

python3 CopyPlots_DNN.py --proc ZZ --prod prod_250315_QCD_CR  --qcd-CR --year 2018 --var lep1_pt 

python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_500bv_M250 --prod prod_250117b_datacards_v18/M250 --res
dnn_ZZbbtt_500bv_M250__etau_os_iso__pg_datacard_zz_res_reduced__qcd__blinded__stack__norm_sig__merge_bins__equalBinWidth
dnn_ZHbbtt_500bv_M800__etau_os_iso__pg_datacard_res_reduced__qcd__blinded__stack__norm_sig__merge_bins__equalBinWidth.png

python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_500bv_M800 --prod prod_250117b_datacards_v22/M800 --res

python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500 --prod prod_240808
python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500 --prod prod_240822
python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500 --prod prod_240822

python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500_250 --prod prod_240808 --res
python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500_600 --prod prod_240808 --res
python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500_2000 --prod prod_240808 --res

python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500_600 --prod prod_240822 --res
python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500_1000 --prod prod_240822 --res
python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500_2000 --prod prod_240822 --res

python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500_600 --prod prod_240822 --res
python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500_1000 --prod prod_240822 --res
python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500_2000 --prod prod_240822 --res

python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500 --prod prod_240824
python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500 --prod prod_240824
python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500 --prod prod_240824

python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500_600 --prod prod_240824 --res
python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500_1000 --prod prod_240824 --res
python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500_2000 --prod prod_240824 --res

python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500_600 --prod prod_240824 --res
python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500_1000 --prod prod_240824 --res
python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500_2000 --prod prod_240824 --res

python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500_600 --prod prod_240824 --res
python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500_1000 --prod prod_240824 --res
python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500_2000 --prod prod_240824 --res

python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500 --prod prod_241018
python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500 --prod prod_241018
python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500 --prod prod_241018

# final version of the thesis

python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500 --prod prod_241216 --nodata False
python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500 --prod prod_241216 --nodata False
python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500 --prod prod_241216 --nodata False

python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500_600 --prod prod_241216 --res --nodata False
python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500_1000 --prod prod_241216 --res --nodata False
python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500_2000 --prod prod_241216 --res --nodata False

python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500_600 --prod prod_241216 --res --nodata False
python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500_1000 --prod prod_241216 --res --nodata False
python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500_2000 --prod prod_241216 --res --nodata False

python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500_600 --prod prod_241216 --res --nodata False
python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500_1000 --prod prod_241216 --res --nodata False
python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500_2000 --prod prod_241216 --res --nodata False

# final version of the thesis + adjusted y axis range

python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500 --prod prod_250106 --nodata False
python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500 --prod prod_250106 --nodata False
python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500 --prod prod_250106 --nodata False

python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500_600 --prod prod_250106 --res --nodata False
python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500_1000 --prod prod_250106 --res --nodata False
python3 CopyPlots.py --proc ZZ --var dnn_ZZbbtt_kl_500_2000 --prod prod_250106 --res --nodata False

python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500_600 --prod prod_250106 --res --nodata False
python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500_1000 --prod prod_250106 --res --nodata False
python3 CopyPlots.py --proc ZbbHtt --var dnn_ZHbbtt_kl_500_2000 --prod prod_250106 --res --nodata False

python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500_600 --prod prod_250106 --res --nodata False
python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500_1000 --prod prod_250106 --res --nodata False
python3 CopyPlots.py --proc ZttHbb --var dnn_ZHbbtt_kl_500_2000 --prod prod_250106 --res --nodata False

'''

if __name__ == "__main__" :

    from optparse import OptionParser
    parser = OptionParser()
    parser.add_option("--proc",         dest="proc",         default='ZZ',                  choices=["ZZ", "ZbbHtt", "ZttHbb"]                )
    parser.add_option("--var",          dest="var",          default="dnn_auto", help="can be a real var or 'dnn_auto' or 'kinfit_auto'")
    parser.add_option("--year",         dest="years",          default='2018,2017,2016,2016_HIPM',                                                     )
    parser.add_option("--prod",         dest="prod",         default='prod_240808',                                                           )
    parser.add_option("--pg",           dest="pg",         default=None, help="process group name (leave empty for default plot pg name)")
    parser.add_option("--logY",           dest="logY",     choices=["auto", "true", "false"],    default="auto", help="logY. Set to auto will use log for resolved only")
    parser.add_option("--normSig",           dest="normSig",     choices=["auto", "true", "false"],    default="auto", help="normSig. ")
    parser.add_option("--res",          dest="res",          default=False,                 action='store_true'                               )
    parser.add_option("--masses",       dest="masses",          default="",                help="resonant masses"  )
    parser.add_option("--nodata",       dest="nodata",       default=True,                  action='store_false'                              )
    parser.add_option("--qcd-CR",       dest="qcd_CR",       default=False,                  action='store_true', help="copy QCD B,C,D CRs"                              )
    parser.add_option("--DNN",       dest="DNN",       default=False,                  action='store_true', help="DNN mode (blinded, equal bin diwth,etc)"                              )
    (options, args) = parser.parse_args()

    proc = options.proc
    prod = options.prod
    pg = "pg_"+options.pg if options.pg else None
    var = options.var
    masses = options.masses.split(",") if options.res else [0]
    if options.DNN:
        VAR = 'dnn'
        if options.res:
            # mass = options.var.split('_')[-1]
            VAR = 'dnn_M{mass}'
        if var == "dnn_auto" and proc == "ZZ":
            if options.res: var = "M{mass}/dnn_ZZbbtt_500bv_M{mass}"
            else: var = "dnn_ZZbbtt_500bv"
        elif var == "dnn_auto":
            if options.res: var = "M{mass}/dnn_ZHbbtt_500bv_M{mass}"
            else: var = "dnn_ZHbbtt_500bv"
    elif var == "kinfit_auto":
        VAR = "kinfit"
    else:
        VAR = var

    if proc == 'ZZ':  
        prefix = 'EC90'
        if not pg: pg = 'pg_zz'
        if options.res: pg = 'pg_zz_res'
    else:             
        prefix = 'OC90'
        if not pg: pg = 'pg_plot'
        if options.res: pg = 'pg_plot_res'

    if options.nodata:
        nodata = '__nodata'
    else:
        nodata = ''

    maindir = '/data_CMS/cms/cuisset/cmt/FeaturePlot'
    # years = [f'ul_2016_HIPM_{proc}_v12', f'ul_2016_{proc}_v12', f'ul_2017_{proc}_v12', f'ul_2018_{proc}_v12']
    years = [f'bul_{year}_{proc}_v12' for year in options.years.split(",")]
    categories = [f'cat_{proc}_{prefix}_resolved_1b_HPSTau', f'cat_{proc}_{prefix}_resolved_2b_HPSTau', f'cat_{proc}_{prefix}_boosted_bb_HPSTau', f'cat_{proc}_{prefix}_boosted_bb_boostedTau']
    channels = ['etau', 'mutau', 'tautau']
    if options.qcd_CR:
        qcd_regions = ["ss_iso", "ss_inviso", "os_inviso"]
    else:
        qcd_regions = ["os_iso"]

    dn = os.path.dirname(os.path.realpath(__file__))
    outdir = f'{dn}/TMP_PLOTS'
    os.system(f'mkdir -p {outdir}')

    # '/data_CMS/cms/vernazza/cmt/FeaturePlot/ul_2018_ZZ_v12/cat_ZZ_elliptical_cut_90_resolved_1b/prod_240808/dnn_ZZbbtt_kl_500_200__etau_os_iso__pg_zz_res__qcd__nodata__stack__logY__equalBinWidth.pdf'

    for year in years:
        for cat in categories:
            for ch in channels:
                if options.res: pathlib.Path(f"{outdir}/{GetYear(year)}/{GetCat(cat)}").mkdir(parents=True, exist_ok=True)
                for mass in masses:
                    for qcd_region in qcd_regions:
                        # dnn_ZZbbtt_500bv_M250__etau_os_iso__pg_datacard_zz_res_reduced__qcd__blinded__stack__norm_sig__merge_bins__equalBinWidth
                        if options.res and options.DNN:
                            current_var = var.format(mass=mass)
                            current_VAR = VAR.format(mass=mass)
                        elif options.res and var == "kinfit_auto":
                            rebin = ""
                            if int(mass) < 1000:
                                current_var = "ZZKinFit_mass_res_low"
                                if "boostedTau" in cat: rebin = "__rebin2"
                            elif int(mass) < 1500:
                                current_var = "ZZKinFit_mass_res"
                                if "boosted" in cat: rebin = "__rebin2"
                            else:
                                current_var = "ZZKinFit_mass_res_high"
                                rebin = "__rebin5" 
                            current_var = f"/M{mass}/" + current_var
                            current_VAR = VAR + f"_M{mass}"
                        else:
                            current_var = var
                            current_VAR = VAR
                        
                        # logY
                        if options.DNN and options.logY == "auto":
                            logY = not "boosted" in cat
                        elif options.logY == "true": logY = True
                        else: logY = False
                        # normSig
                        if options.DNN and (options.res or not logY) and options.normSig == "auto":
                            normSig = "__norm_sig"
                        elif options.normSig == "true":
                            normSig = "__norm_sig"
                        else: normSig = ""

                        if options.qcd_CR:
                            pdf = f'{maindir}/{year}/{cat}/{prod}/{current_var}__{ch}_{qcd_region}__{pg}__stack{"__logY" if logY else ""}.pdf'
                        elif options.DNN:
                            log_opts = ""
                            if logY: log_opts += "__logY"
                            if options.res or not logY: log_opts += "__norm_sig"
                            pdf = f'{maindir}/{year}/{cat}/{prod}/{current_var}__{ch}_{qcd_region}__{pg}__qcd__blinded__stack{log_opts}{normSig}__merge_bins__equalBinWidth.pdf'
                        elif var == "kinfit_auto":
                            pdf = f'{maindir}/{year}/{cat}/{prod}/{current_var}__{ch}_{qcd_region}__{pg}__qcd__nodata__stack{"__logY" if logY else ""}{normSig}{rebin}.pdf'
                        else:
                            pdf = f'{maindir}/{year}/{cat}/{prod}/{current_var}__{ch}_{qcd_region}__{pg}__qcd__stack{"__logY" if logY else ""}{normSig}.pdf'
                        # print(pdf)
                        if not os.path.isfile(pdf):
                            print(" ### MISSING:", pdf)
                        else:
                            PROC = GetProc(proc)
                            YEAR = GetYear(year)
                            CAT = GetCat(cat)
                            CH = ch
                            if options.res:
                                outname = f'{YEAR}/{CAT}/{current_VAR}_{PROC}_{CH}.pdf'
                            elif options.qcd_CR:
                                outname = f'{current_VAR}_{PROC}_{CH}_{qcd_region}_{CAT}_{YEAR}.pdf'
                            else:
                                outname = f'{current_VAR}_{PROC}_{CH}_{CAT}_{YEAR}.pdf'
                            os.system(f'cp {pdf} {outdir}/{outname}')