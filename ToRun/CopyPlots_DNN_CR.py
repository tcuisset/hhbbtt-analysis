import sys,os
from pathlib import Path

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
    elif 'CR_resolved_b' in cat: return "CR_resolved_b"
    else: return cat

def GetProc(proc):
    if proc == 'ZZ': return 'ZZbbtt'
    else: return proc

if __name__ == "__main__" :

    from optparse import OptionParser
    parser = OptionParser()
    parser.add_option("--proc",         dest="proc",         default='ZZ',                  choices=["ZZ", "ZbbHtt", "ZttHbb"]                )
    parser.add_option("--var",          dest="var",          default='dnn_ZZbbtt',                                                     )
    parser.add_option("--masses",       dest="masses",          default='0,200,500,1000,2000,3000,4000,5000',                                                     )
    parser.add_option("--prod",         dest="prod",         default='prod_250315_DNN0417',                                                           )
    parser.add_option("--year",         dest="year",         default='2018',                                                           )
    parser.add_option("--cats",         dest="cats",         default='cat_ZZ_EC90_CR_resolved_b',                                                           )
    #parser.add_option("--res",          dest="res",          default=False,                 action='store_true'                               )
    #parser.add_option("--nodata",       dest="nodata",       default=True,                  action='store_false'                              )
    (options, args) = parser.parse_args()

    proc = options.proc
    prod = options.prod
    var = options.var
    masses = options.masses.split(",")
    # VAR = 'dnn'
    # if options.res:
    #     mass = options.var.split('_')[-1]
    #     VAR = f'dnn_{mass}'

    if proc == 'ZZ':  
        pg = 'pg_zz'
        #if options.res: pg = 'pg_datacard_zz_res_reduced'
    else:             
        pg = 'pg_plot'
        #if options.res: pg = 'pg_datacard_res_reduced'

    nodata = ''
    # if options.nodata:
    #     nodata = '__nodata'
    # else:
    #     nodata = ''

    maindir = '/data_CMS/cms/cuisset/cmt/FeaturePlot'
    # years = [f'ul_2016_HIPM_{proc}_v12', f'ul_2016_{proc}_v12', f'ul_2017_{proc}_v12', f'ul_2018_{proc}_v12']
    years = [f'bul_{yr}_{proc}_v12' for yr in options.year.split(",")]
    categories = options.cats.split(",")#["cat_ZZ_EC90_CR_resolved_b"] #[f'cat_{proc}_{prefix}_resolved_1b_HPSTau', f'cat_{proc}_{prefix}_resolved_2b_HPSTau', f'cat_{proc}_{prefix}_boosted_bb_HPSTau', f'cat_{proc}_{prefix}_boosted_bb_boostedTau']
    channels = ['etau', 'mutau', 'tautau']

    dn = os.path.dirname(os.path.realpath(__file__))
    outdir = f'{dn}/TMP_PLOTS'
    os.system(f'mkdir -p {outdir}')

    # '/data_CMS/cms/vernazza/cmt/FeaturePlot/ul_2018_ZZ_v12/cat_ZZ_elliptical_cut_90_resolved_1b/prod_240808/dnn_ZZbbtt_kl_500_200__etau_os_iso__pg_zz_res__qcd__nodata__stack__logY__equalBinWidth.pdf'

    for year in years:
        for cat in categories:
            try:
                Path(f"{outdir}/{GetYear(year)}/{GetCat(cat)}").mkdir(parents=True, exist_ok=True)
            except FileExistsError: pass
            for ch in channels: 
                for mass in masses:
                    if int(mass) == 0:
                        mass_str = ""
                        rebin = ""
                        if ch == "tautau": nbins = "10b"
                        else: nbins = "30b"
                    else: # resonant
                        mass_str = f"_M{mass}"
                        nbins = "100b"
                        if ch == "tautau": rebin = "__rebin10"
                        else: rebin = "__rebin5"
                    # dnn_ZZbbtt_10b__etau_os_iso__pg_zz__qcd__stack__logY
                    pdf = f'{maindir}/{year}/{cat}/{prod}/{var}_{nbins}{mass_str}__{ch}_os_iso__{pg}__qcd__stack__logY{rebin}.pdf'
                    # print(pdf)
                    if not os.path.isfile(pdf):
                        print(" ### MISSING:", pdf)
                    else:
                        PROC = GetProc(proc)
                        YEAR = GetYear(year)
                        CAT = GetCat(cat)
                        CH = ch
                        outname = f'{var}{mass_str}_{CH}_{YEAR}.pdf'
                        os.system(f'cp {pdf} {outdir}/{GetYear(year)}/{GetCat(cat)}/{outname}')