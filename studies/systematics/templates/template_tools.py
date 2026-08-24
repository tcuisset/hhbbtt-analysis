import uproot
import awkward as ak
import numpy as np
import hist
import matplotlib.pyplot as plt
import mplhep as hep
plt.style.use(hep.style.CMS)
from collections import defaultdict
import matplotlib
# matplotlib.use("agg")
# import matplotlib.style as mplstyle
# mplstyle.use('fast')
import cycler
import itertools
import os
from tqdm.auto import tqdm

############### Loading datacards ############
def extract_category(path):
    """ extract year, category, region from a path to a ROOT shape file in a line of a datacard """
    split_slash = path.split("/")
    for token in split_slash:
        if "ul_" in token: year = token.split("_")[1]
        if "2016_HIPM" in path: year = "2016preVFP"
        elif "2016_" in path: year = "2016postVFP"
        if token.startswith("cat_"):
            category = token.split("C90_")[1]
        if ".root" in token:
            for reg_cand in ["etau", "mutau", "tautau"]:
                if reg_cand in token: region = reg_cand
    return year, category, region

def load_card(card):
    """ Returns a dict year -> categort -> region -> path to ROOT shape file"""
    histos_paths = []
    histos_paths_dict = {}
    with open(card) as f:
        for l in f.readlines():
            if not l.startswith("shapes"): continue
            for token in l.split(" "):
                if token.startswith("/") and token.endswith(".root"):
                    histos_paths.append(token)
                    year, category, region = extract_category(token)
                    histos_paths_dict.setdefault(year, dict()).setdefault(category, dict())[region] = token
    return histos_paths_dict
def get_all_processes(f):
    """ list processes present in ROOT shape file"""
    all_processes = set()
    for key in f.keys(cycle=False):
        if not "_CMS_" in key: continue
        all_processes.add(key.split("_CMS_")[0])
    if "qcd" in f.keys(cycle=False): all_processes.add("qcd")
    return all_processes
def get_all_processes_from_card(card):
    """ List processes present in a datacard"""
    processes = []
    with open(card) as f:
        for l in f.readlines():
            if not l.startswith("process"): continue
            for token in l.split(" "):
                if len(token) > 1 and not "." in token and token != "process":
                    processes.append(token)
            break
    seen = set() # removing duplicates keeping order
    return [x for x in processes if not (x in seen or seen.add(x))]
def is_process_signal(proc):
    return "signal" in proc or "ggX" in proc or "Zprime" in proc

def year_period_to_year(year_period):
    return year_period.split("_")[0].replace("preVFP", "").replace("postVFP", "")




############ histograms
def convert_binning(h, rebin_factor=None):
    """ Convert the binning of an input histogram, to replace a Variable binning to an Integer binning (makes all bins have equal width)
    Used to convert DNN histograms to equal-bin-width histograms before plotting
    """
    old_axis = h.axes[0]
    new_axis = hist.axis.Integer(0, len(old_axis.edges)-1, name=old_axis.name, label=old_axis.label)
    # new_axis = hist.axis.Regular((len(old_axis.edges)-1), 0., 1., name=old_axis.name, label=old_axis.label)
    new_h = hist.Hist(new_axis, storage=h.storage_type())
    new_h.view(True).value = h.view(True).value
    new_h.view(True).variance = h.view(True).variance
    if rebin_factor:
        new_h = new_h[::hist.rebin(rebin_factor)]
    return new_h

def load_histos_from_shape_file(shape_file_path, process_list, syst):
    """ Take a shape ROOT file (that is used as input to combine, referenced in datacard) and load the given processes :
    nominal, syst up and syst down for given systematic
    if process_list is a list sum the processes
    """
    if not isinstance(process_list, list): process_list = [process_list]
    hists_nominal, hists_up, hists_down = [], [], []
    with uproot.open(shape_file_path) as f:
        for process in process_list:
            if process == "qcd": continue
            if process not in ["dy", "tt"] and not process in f: continue
            nominal = f[process].to_hist()
            hists_nominal.append(nominal)
            try:
                hists_up.append(f[process+"_"+syst+"Up"].to_hist())
                hists_down.append(f[process+"_"+syst+"Down"].to_hist())
            except uproot.KeyInFileError:
                try:
                    hists_up.append(f[process+"_"+syst+"Up_converted_lnN"].to_hist())
                    hists_down.append(f[process+"_"+syst+"Down_converted_lnN"].to_hist())
                except uproot.KeyInFileError:
                    print(f"Could not find {process}_{syst}Up/Down")
                    hists_up.append(nominal)
                    hists_down.append(nominal)
        if len(hists_nominal) == 0:
            #print("Nothing to plot")
            return None
            #raise ValueError("Nothing to plot")
        hists = (sum(hists_nominal), sum(hists_up), sum(hists_down))
        hists = map(convert_binning, hists)
    return tuple(hists)


############ utils
class NamedClass:
    """ Class object to serve as mock object """
    def __init__(self, name):
        self.name = name

class MockConfig:
    @property
    def processes(self):
        c = NamedClass(None)
        def get(name):
            p = NamedClass(name)
            p.isSignal = ("signal" in name or name.startswith("ggXZZ") or name.startswith("Zprime_Zh"))
            return p
        c.get = get
        return c

def make_mock_config(**kwargs):
    mock_config = MockConfig()
    if "year_period" in kwargs:
        if "2016" in kwargs["year_period"]:
            kwargs["year"] = 2016
        else:
            kwargs["year"] = float(kwargs["year_period"])

        kwargs["name"] = kwargs["name"].replace("preVFP", "_HIPM")
        kwargs["name"] = kwargs["name"].replace("postVFP", "")
        # kwargs["year"] = kwargs["year"].replace("preVFP", "")
        # kwargs["year"] = kwargs["year"].replace("postVFP", "")
        
        # del kwargs["year_period_cards"]
    for key, val in kwargs.items():
        setattr(mock_config, key, val)
    return mock_config


def make_div(c, var):
    """ Computing relative template variations ratio : r = var/c
     - if central is 0 and variation is zero : set ratio to 1
     - if central is 0 and variation != 0 : problematic here. Set ratio to zero for lack of better option
     - if central is !=0 and variation is 0 : just set ratio to zero 
    """
    return np.where((var==0)&(c==0), 1., np.divide(var, c, where=c!=0, out=np.zeros_like(c)))

def template_ratio_for_enveloppe(central, up, down, flow):
    """ Compute the enveloppe relative template variations in a way to be used for avergaing/template
    If
     - central&var != 0 -> just put var/central
     - central=0 & var != 0 -> use the relative stat uncertainty on the varied template to get an estimate (clamping to 0 min)
     - central != 0 & var = 0 -> put 0
    """
    ups = make_div(central.view(flow).value, up.view(flow).value)
    downs = make_div(central.view(flow).value, down.view(flow).value)
    return (
        # in case central=0 & var!=0, we set the enveloppe up to 1+ the relative stat uncertainty.
        np.divide(up.values(flow)+np.sqrt(up.variances(flow)), up.values(flow), where=(central.values(flow)==0)&(up.values(flow)!=0), out=np.maximum(ups, downs)),
        
        # for down, same but clamp at zero
        np.divide(np.maximum(up.values(flow)-np.sqrt(up.variances(flow)), 0.), up.values(flow), where=(central.values(flow)==0)&(up.values(flow)!=0), out=np.minimum(ups, downs))
    )


########### Plotting helpers
def plot_stat_errorbar(ax, central, flow):
    # np.divide with "where" and "out" ensures that when denominator is 0 then the value from "out" is taken
    # for stat uncert : if value is zero put a zero bar (we do not know anything). Maybe we could use stat uncert from template variation ?
    ax.errorbar(central.axes[0].centers, np.ones_like(central.axes[0].centers), yerr=np.divide(np.sqrt(central.variances(flow)), central.values(flow), where=central.values(flow)!=0, out=np.zeros_like(central.values(flow))),
        fmt="--", color="black", capsize=5, alpha=0.5)

def plot_variation(ax, central, up, down, flow, variation_label=None, **plot_kwargs):
    ax.plot(central.axes[0].centers, make_div(central.view(flow).value, up.view(flow).value), 
                    label="up" + (" " + variation_label if variation_label else ""), **plot_kwargs)
    ax.plot(central.axes[0].centers, make_div(central.view(flow).value, down.view(flow).value),
            label="down" + (" " + variation_label if variation_label else ""), **plot_kwargs)

def add_lnN_plot_line(ax, config_translated_lnN, mode="lines", xrange=None):
    # marking from framework already chosen log-normal
    if "/" in config_translated_lnN["log_normal"]:
        up, down = map(float, config_translated_lnN["log_normal"].split("/"))
    else:
        up = float(config_translated_lnN["log_normal"])
        down = 1./up
    if mode == "lines":
        ax.axhline(up, color="red", ls="--")
        ax.axhline(down, color="red", ls="--")
    elif mode == "fill":
        if not xrange: xrange = ax.get_xlim()
        ax.add_patch(matplotlib.patches.Rectangle((xrange[0], down), xrange[1], up-down, color="green", alpha=0.1))
    else:
        raise ValueError(mode)



def get_ylim_syst(syst):
    if syst == "QCDscale_V": return (0.6, 1.4)
    if syst in ["CMS_btag_hf", "CMS_btag_lf"]: return (0.7, 1.3)
    if syst in ["CMS_scale_j_FlavorQCD", "QCDscale_VV", "CMS_scale_j_RelativeBal"]  or syst.startswith("CMS_scale_j_RelativeSample_") or syst.startswith("CMS_scale_j_Absolute_"): return (0.7, 1.3)
    if syst.startswith("CMS_scale_j") or syst.startswith("CMS_res_j") or syst.startswith("CMS_scale_met_unclustered_energy") or syst in ["CMS_eff_t_high_pt", ]: return (0.8, 1.2)
    return (0.9, 1.1)
    

# Different kinds of plots we want to make
# -- for resonant, grid of masses for single process
# -- for SM, all processes in a grid
# and : 
# - comparing raw shape with chosen lnN/smoothed shape as appropriate
# - 

class RatioPlotMaker:
    def __init__(self):
        self.flow=False
    
    def get_ylim(self, process):
        if process == "tt": return (0.65, 1.35)
        elif process == "dy": return (0.5, 1.5)
        elif process.startswith("ggXZZ"): return (0.65, 1.35)
        else: return (0.4, 1.6)
    

class RatioValidationNotMassGridBase(RatioPlotMaker):
    def load_info_from_card(self, card_path, cats_to_skip=[]):
        histo_paths = load_card(card_path)
        self.all_processes = get_all_processes_from_card(card_path)
        self.years = list(histo_paths.keys())
        self.categories = list(x for x in set(itertools.chain.from_iterable(histo_paths.values())) if not any(y in x for y in cats_to_skip))
        self.regions = list(set(itertools.chain.from_iterable(itertools.chain.from_iterable(y.values()) for y in histo_paths.values())))

        def sort_(data, order): # sort a list according to the order in another list
            order_index = {v: i for i, v in enumerate(order)}
            return sorted(data, key=lambda x: order_index.get(x, len(order)))
        self.years = sort_(self.years, ["2016preVFP", "2016postVFP", "2017", "2018"])
        self.categories = sort_(self.categories, ["resolved_1b_HPSTau", "resolved_2b_HPSTau", "boosted_bb_HPSTau", "boosted_bb_boostedTau"])
        self.regions = sort_(self.regions, ["etau", "mutau", "tautau"])

    def load_histogram(self, year, category, region, process_list, datacard_path):
        shape_paths_dict = load_card(datacard_path)
        shape_path = shape_paths_dict[year][category][region]

        res = load_histos_from_shape_file(shape_path, process_list=process_list, syst=self.syst_template.format(year=year_period_to_year(year), year_period=year))
        if not res: raise FileNotFoundError(year, category, region, process_list, datacard_path)
        return res
    

    def make_single_plot(self, year, category, region, process_list, ax):
        # ax = self.get_ax(year, category, region)
        try:
            central, up_raw, down_raw = self.load_histogram(year=year, category=category, region=region, process_list=process_list,
                    datacard_path=self.card_path_raw)
            
            ax.axhline(1., ls="--", color="black", lw=0.8)
            plot_stat_errorbar(ax, central, flow=self.flow)

            plot_variation(ax, central, up_raw, down_raw, flow=self.flow,  ls="--", variation_label="Raw")

            mock_config = make_mock_config(year_period=year, name=self.config_template.format(year=year))

            if len(process_list) == 1 and self.translate_shape_to_norm_systematic_fct is not None:
                config_translated_lnN = self.translate_shape_to_norm_systematic_fct(mock_config, category=NamedClass(category), region=NamedClass(region), 
                            process_name=process_list[0], syst=self.syst_template.format(year=year_period_to_year(year), year_period=year), resonant_mass=None)
            else: config_translated_lnN = False

            if config_translated_lnN is not False and "log_normal" in config_translated_lnN: 
                add_lnN_plot_line(ax, config_translated_lnN=config_translated_lnN, mode="fill", xrange=(0, 1))
            elif self.card_path_smooth is not None:
                central_smooth, up_smooth, down_smooth = self.load_histogram(year=year, category=category, region=region, process_list=process_list,
                        datacard_path=self.card_path_smooth)
                plot_variation(ax, central_smooth, up_smooth, down_smooth, flow=self.flow, variation_label="Smooth")
            
            if self.show_template_average:
                up, down = template_ratio_for_enveloppe(central, up_raw, down_raw, flow=self.flow)
                up_avg, down_avg = np.average(np.abs(up-1)+1), np.average(1.-np.abs(1-down))
                edges = central.axes[0].edges
                ax.add_patch(matplotlib.patches.Rectangle((edges[0], down_avg), edges[-1]-edges[0], up_avg-down_avg, color="green", alpha=0.1))
                ax.text(.03, .7, f"Average\n{up_avg:.3f} / {down_avg:.3f}", transform=ax.transAxes, fontsize=self.base_figsize*3)
            
            ax.text(.5, .9, f"{category} {region}", ha="center", transform=ax.transAxes, fontsize=self.base_figsize*3)
            # ax.legend(fontsize=14, loc="lower left")
            if self.ylim: ax.set_ylim(*self.ylim)
        except FileNotFoundError:
            print(f"Could not plot {process_list} {region} {category} {year}")


class SMRatioValidationPlotMaker(RatioValidationNotMassGridBase):
    """ Makes a grid of plot for a given systematic & given SM process 
    grid is made of regions x categories x years
    """
    def __init__(self, card_path_raw, card_path_smooth, config_template, process_list, syst, ncols=8, ylim=None, cats_to_skip=[], translate_shape_to_norm_systematic_fct=None, show_template_average=False):
        self.process_list = process_list
        self.syst_template = syst
        self.ncols = ncols
        self.ylim = ylim
        self.config_template = config_template # ex: bul_{year}_ZZ_v12
        self.card_path_raw=card_path_raw
        self.card_path_smooth=card_path_smooth
        self.show_template_average = show_template_average
        #self.templates_root_pattern_raw = "/data_CMS/cms/cuisset/cmt/CreateDatacards/{config_name}/{category}/prod_250516_fixEC_dnnRes_v5_cards_v4/M{mass}/dnn_ZZbbtt_500bv_M{mass}_datacard_zz_res_reduced_{region}_os_iso.root"
        #self.templates_root_pattern_smoothed = "/data_CMS/cms/cuisset/cmt/CreateDatacards/{config_name}/{category}/prod_250516_fixEC_dnnRes_v5_cards_v4/M{mass}/dnn_ZZbbtt_500bv_M{mass}_datacard_zz_res_reduced_{region}_os_iso.root"
        self.translate_shape_to_norm_systematic_fct = translate_shape_to_norm_systematic_fct
        super().__init__()

        self.base_figsize = 6
        
        self.load_info_from_card(self.card_path_raw, cats_to_skip=cats_to_skip)
    
    def make_figure(self):
        nyears, ncats, nregions = len(self.years), len(self.categories), len(self.regions)
        self.fig, self.axs = plt.subplots(nyears if nyears > 1 else ncats, nregions*ncats if nyears > 1 else nregions, squeeze=False,
                    figsize=(nregions*ncats*self.base_figsize if nyears > 1 else nregions*self.base_figsize, (nyears if nyears > 1 else ncats)*self.base_figsize),
                    sharex=True, sharey=False, dpi=80)
        self.fig.subplots_adjust(left=0.08, right=0.99, bottom=0.01, top=0.95, wspace=0, hspace=0)
        for iy, ix in np.ndindex(self.axs.shape):
            ax = self.axs[iy, ix]
            ax.set_xticks([])
            ax.set_xticks([], minor=True)
            if ix != 0:
                ax.set_yticklabels([])
                # ax.set_yticks([], minor=True)
            ax.grid(visible=True, which="major")

    def get_ax(self, year, category, region):
        cat_idx = self.categories.index(category) if category else 0
        reg_idx = self.regions.index(region) if region else 0
        if len(self.years) == 1:
            assert year in self.years
            # categories are rows, regions are columns
            return self.axs[cat_idx, self.region.index(region)]
        else:
            # years are rows, categories & regions are columns
            return self.axs[self.years.index(year), cat_idx*len(self.regions)+reg_idx]


    def plot_all(self):
        self.make_figure()

        for year in self.years:
            for category in self.categories:
                for region in self.regions:
                    self.make_single_plot(year, category, region, process_list=self.process_list, ax=self.get_ax(year, category=category, region=region))
            ax=self.get_ax(year, category=None, region=None)
            ax.text(.5, .2, f"{year}", ha="center", transform=ax.transAxes, fontsize=self.base_figsize*4)

        # self.axs.flatten()[-1].legend(*self.axs.flatten()[0].get_legend_handles_labels())
        for iy, ix in np.ndindex(self.axs.shape):
            if iy == 0:
                self.axs[iy, ix].legend(fontsize=14, loc="lower left")
        self.fig.suptitle(self.syst_template + " " + " ".join(self.process_list))
        return dict(figure=self.fig)

class RatioValidationAllProcessesMaker(RatioValidationNotMassGridBase):
    """ Makes a grid of plot for a given systematic showing all processes
    mostly suite for resonant where there is only one category (boostedTau)
    rows = processes, columns = years*region
    """
    def __init__(self, card_path_raw, card_path_smooth, config_template, syst, ylim=None, cats_to_skip=[], translate_shape_to_norm_systematic_fct=None, show_template_average=False):
        self.syst_template = syst
        self.ylim = ylim
        self.config_template = config_template # ex: bul_{year}_ZZ_v12
        self.card_path_raw=card_path_raw
        self.card_path_smooth=card_path_smooth
        self.show_template_average = show_template_average
        #self.templates_root_pattern_raw = "/data_CMS/cms/cuisset/cmt/CreateDatacards/{config_name}/{category}/prod_250516_fixEC_dnnRes_v5_cards_v4/M{mass}/dnn_ZZbbtt_500bv_M{mass}_datacard_zz_res_reduced_{region}_os_iso.root"
        #self.templates_root_pattern_smoothed = "/data_CMS/cms/cuisset/cmt/CreateDatacards/{config_name}/{category}/prod_250516_fixEC_dnnRes_v5_cards_v4/M{mass}/dnn_ZZbbtt_500bv_M{mass}_datacard_zz_res_reduced_{region}_os_iso.root"
        self.translate_shape_to_norm_systematic_fct = translate_shape_to_norm_systematic_fct
        super().__init__()
        self.base_figsize = 6
        
        self.load_info_from_card(self.card_path_raw, cats_to_skip=cats_to_skip)

        self.processes = [proc for proc in self.all_processes if proc not in ["qcd", "data"]]
    
    def make_figure(self):
        nyears, ncats, nregions, nprocs = len(self.years), len(self.categories), len(self.regions), len(self.processes)
        self.fig, self.axs = plt.subplots(nprocs, nyears*nregions*ncats, squeeze=False,
                    figsize=(nyears*nregions*ncats*self.base_figsize, nprocs*self.base_figsize),
                    sharex=True, sharey=False, dpi=80)
        self.fig.subplots_adjust(left=0.08, right=0.99, bottom=0.01, top=0.95, wspace=0, hspace=0)
        for iy, ix in np.ndindex(self.axs.shape):
            ax = self.axs[iy, ix]
            ax.set_xticks([])
            ax.set_xticks([], minor=True)
            if ix != 0:
                ax.set_yticklabels([])
                # ax.set_yticks([], minor=True)
            ax.grid(visible=True, which="major")

    def get_ax(self, process, year, category, region):
        year_idx = self.years.index(year) if year else 0
        cat_idx = self.categories.index(category) if category else 0
        reg_idx = self.regions.index(region) if region else 0
        return self.axs[self.processes.index(process), cat_idx*len(self.regions)*len(self.years)+year_idx*len(self.regions)+reg_idx]

    def plot_all(self):
        self.make_figure()
        for process in self.processes:
            for year in self.years:
                for category in self.categories:
                    for region in self.regions:
                        self.make_single_plot(year, category, region, process_list=[process], ax=self.get_ax(year=year, category=category, region=region, process=process))
            ax=self.get_ax( year=None, category=None, region=None, process=process)
            ax.text(.5, .2, f"{process}", ha="center", transform=ax.transAxes, fontsize=self.base_figsize*4)

        # self.axs.flatten()[-1].legend(*self.axs.flatten()[0].get_legend_handles_labels())
        for iy, ix in np.ndindex(self.axs.shape):
            if iy == 0:
                self.axs[iy, ix].legend(fontsize=14, loc="lower left")
        self.fig.suptitle(self.syst_template + " " + " ".join(self.categories))
        return dict(figure=self.fig)


class ResonantMassGridRatioPlotMaker(RatioPlotMaker):
    """ Makes a grid of plot for different masses (meant to plot parametrized DNN distribution) for a single year, category, region, process
    """
    def __init__(self, process, category, region, syst, masses, mock_config, ncols=8, ylim=None, translate_shape_to_norm_systematic_fct=None):
        self.base_process = process
        self.masses = masses
        self.mock_config = mock_config
        self.ncols = ncols
        self.ylim = ylim
        self.templates_root_pattern = "/data_CMS/cms/cuisset/cmt/CreateDatacards/{config_name}/{category}/prod_250516_fixEC_dnnRes_v5_cards_v4/M{mass}/dnn_ZZbbtt_500bv_M{mass}_datacard_zz_res_reduced_{region}_os_iso.root".format(config_name=mock_config.name, category=category, region=region, mass="{mass}")
        self.translate_shape_to_norm_systematic_fct = translate_shape_to_norm_systematic_fct
        super().__init__()
    
    def make_figure(self):
        self.fig, self.axs = plt.subplots(len(self.masses)//self.ncols+1, self.ncols, squeeze=False, figsize=( self.ncols*7, (len(self.masses)//self.ncols+1)*7),
                            sharex=True, sharey=True, dpi=100)
        plt.subplots_adjust(wspace=0, hspace=0)
    
    def plot_average_enveloppe_from_templates(self, total_ups, total_downs):
        # compute average up and down. 
        # symmetrize to make sure up is always >=1 and down <=1
        up_avg, down_avg = np.average(np.abs(total_ups-1)+1), np.average(1.-np.abs(1-total_downs))
        for ax in self.axs.flatten():
            # taking enveloppe from actual data
            ax.add_patch(matplotlib.patches.Rectangle((0., down_avg), ax.get_xlim()[1], up_avg-down_avg, color="green", alpha=0.1))
            # ax.axhline(up_avg, color="green", ls="--")
            # ax.axhline(down_avg, color="green", ls="--")
    
    def plot_lnN_lines_from_config(self):
        for mass, ax in zip(self.masses, self.axs.flatten()):
            config_translated_lnN = self.translate_shape_to_norm_systematic_fct(self.mock_config, category=NamedClass(self.category), region=NamedClass(self.region), 
                        process_name=self.process.format(mass=mass), syst=self.syst, resonant_mass=mass)
            if config_translated_lnN is False or not "log_normal" in config_translated_lnN: 
                continue
                #raise ValueError(config_translated_lnN, mock_config.name, NamedClass(category).name, NamedClass(region).name, 
                #            base_process.format(mass=mass), syst, mass)
            add_lnN_plot_line(ax, config_translated_lnN=config_translated_lnN)

    def add_figure_title(self):
        self.fig.suptitle(self.process + " " + self.region + f"\nUp avg={self.res['up_avg']:.2f} Down avg={self.res['down_avg']:.2f}")

    def plot_all(self):
        self.make_figure()

        total_ups, total_downs = [], []

        for mass, ax in zip(self.masses, self.axs.flatten()):
            process = self.base_process.format(mass=mass) # for resonant signal

            if self.ylim: ax.set_ylim(*self.ylim)
            else: ax.set_ylim(*self.get_ylim(process))

            central, up, down = load_histos_from_shape_file(shape_file_path=self.templates_root_pattern.format(mass=mass), process_list=[process], syst=self.syst)
            
            ax.axhline(1., ls="--", color="black", lw=0.8)
            plot_stat_errorbar(ax, central, flow=self.flow)
            plot_variation(ax, central, up, down)
            
            ax.text(0.95, 0.95, f"M={mass} GeV", transform=ax.transAxes, ha="right", va="top")

            # computing up/down ratio values to then take the average up/down over all masses to replace with lnN
            enveloppe_up, enveloppe_down = template_ratio_for_enveloppe(central, up, down, flow=self.flow)
            total_ups.append(enveloppe_up)
            total_downs.append(enveloppe_down)
        

        self.plot_average_enveloppe_from_templates(self, total_ups=np.concatenate(total_ups), total_downs=np.concatenate(total_downs))
        if self.translate_shape_to_norm_systematic_fct is not None:
            self.plot_lnN_lines_from_config(self)
            

        self.axs.flatten()[-1].legend(*self.axs.flatten()[0].get_legend_handles_labels())

        self.res |= dict(up_avg=self.up_avg, down_avg=self.down_avg)
        return dict(figure=self.fig, up_avg=self.up_avg, down_avg=self.down_avg)

def make_ratio_plots(process, category, region, syst, masses, mock_config, translate_shape_to_norm_systematic_fct,
                    ncols=8, ylim=None, ignore_missing=True):
    """ Make ratio plots comparing smoothed & non-smoothed values and also showing the log-normal value """

    plotMaker = ResonantMassGridRatioPlotMaker(process=process, category=category, region=region, syst=syst, masses=masses, mock_config=mock_config, translate_shape_to_norm_systematic_fct=translate_shape_to_norm_systematic_fct, ncols=ncols)
    config_name = mock_config.name
    base_process = process
    
    fig, axs = plt.subplots(len(masses)//ncols+1, ncols, squeeze=False, figsize=( ncols*7, (len(masses)//ncols+1)*7),
                            sharex=True, sharey=True, dpi=100)
    plt.subplots_adjust(wspace=0, hspace=0)
    total_ups, total_downs = [], []
    for mass, ax in zip(masses, axs.flatten()):
        process = base_process.format(mass=mass) # for resonant signal
        if ylim: ax.set_ylim(*ylim)
        elif process == "tt": ax.set_ylim(0.65, 1.35)
        elif process == "dy": ax.set_ylim(0.5, 1.5)
        elif process.startswith("ggXZZ"): ax.set_ylim(0.65, 1.35)
        else: ax.set_ylim(0.4, 1.6)
        # /grid_mnt/data__data.polcms/cms/cuisset/ZHbbtautau/combine/RunCombineZZbbtautau/Res33ZZ/FullRun2_ZZbbtt/prod_250516_fixEC_dnnRes_v9_cards_v27_nosmooth/dnn_ZZbbtt_500bv_M__MASS__/M5000/FullRun2_ZZbbtt_dnn_ZZbbtt_500bv_M__MASS___os_iso.txt
        templates_root = f"/data_CMS/cms/cuisset/cmt/CreateDatacards/{config_name}/{category}/prod_250516_fixEC_dnnRes_v9_cards_v27_nosmooth/M{mass}/dnn_ZZbbtt_500bv_M{mass}_datacard_res_auto_{region}_os_iso.root"
        templates_root_smoothed = {
            # "Smoothed":f"/data_CMS/cms/cuisset/cmt/CreateDatacards/bul_2018_ZZ_v12/{category}/prod_250516_fixEC_dnnRes_v5_cards_v4_smoothed/M{mass}/dnn_ZZbbtt_500bv_M{mass}_datacard_zz_res_reduced_{region}_os_iso.root",
            "SmoothedSym":f"/data_CMS/cms/cuisset/cmt/CreateDatacards/{config_name}/{category}/prod_250516_fixEC_dnnRes_v9_cards_v27_smooth/M{mass}/dnn_ZZbbtt_500bv_M{mass}_datacard_res_auto_{region}_os_iso.root"
        }
        # smoothed : prod_250516_fixEC_dnnRes_v5_cards_v4_smoothed prod_250516_fixEC_dnnRes_v5_cards_v5_testlnN8_newSmooth3
        with uproot.open(templates_root) as f:
            try:
                hs_raw = f[process], f[f"{process}_{syst}Up"], f[f"{process}_{syst}Down"]
            except uproot.KeyInFileError as e:
                if ignore_missing:
                    return False
                else:
                    raise
            central, up, down = (convert_binning(h.to_hist()) for h in hs_raw)
            flow=False
            variation_label = None
            plot_kwargs = dict()
            # np.divide with "where" and "out" ensures that when denominator is 0 then the value from "out" is taken
            # for stat uncert : if value is zero put a zero bar (we do not know anything). Maybe we could use stat uncert from template variation ?
            ax.errorbar(central.axes[0].centers, np.ones_like(central.axes[0].centers), yerr=np.divide(np.sqrt(central.variances(flow)), central.values(flow), where=central.values(flow)!=0, out=np.zeros_like(central.values(flow))),
                fmt="--", color="black", capsize=5, alpha=0.5)
            
            ax.plot(central.axes[0].centers, make_div(central.view(flow).value, up.view(flow).value), 
                    label="up" + (" " + variation_label if variation_label else ""), **plot_kwargs)
            ax.plot(central.axes[0].centers, make_div(central.view(flow).value, down.view(flow).value),
                    label="down" + (" " + variation_label if variation_label else ""), **plot_kwargs)
            ax.text(0.95, 0.95, f"M={mass} GeV", transform=ax.transAxes, ha="right", va="top")

            for smooth_label, smooth_file_path in templates_root_smoothed.items():
                with uproot.open(smooth_file_path) as f_smooth:
                    hs_raw = f_smooth[process], f_smooth[f"{process}_{syst}Up"], f_smooth[f"{process}_{syst}Down"]
                    _, up_smooth, down_smooth = (convert_binning(h.to_hist()) for h in hs_raw)
                    ax.plot(central.axes[0].centers, make_div(central.view(flow).value, up_smooth.view(flow).value),
                            label="up " + smooth_label, ls="--", **plot_kwargs)
                    ax.plot(central.axes[0].centers, make_div(central.view(flow).value, down_smooth.view(flow).value),
                            label="down " + smooth_label, ls="--", **plot_kwargs)
            # computing up/down ratio values to then take the average up/down to replace with lnN
            enveloppe_up, enveloppe_down = template_ratio_for_enveloppe(central, up, down, flow=flow)
            total_ups.append(enveloppe_up)
            total_downs.append(enveloppe_down)
    # compute average up and down. 
    # symmetrize to make sure up is always >=1 and down <=1
    up_avg, down_avg = np.average(np.abs(np.concatenate(total_ups)-1)+1), np.average(1.-np.abs(1-np.concatenate(total_downs)))
    for mass, ax in zip(masses, axs.flatten()):
        # taking enveloppe from actual data
        ax.add_patch(matplotlib.patches.Rectangle((0., down_avg), ax.get_xlim()[1], up_avg-down_avg, color="green", alpha=0.1))
        # ax.axhline(up_avg, color="green", ls="--")
        # ax.axhline(down_avg, color="green", ls="--")

        config_translated_lnN = translate_shape_to_norm_systematic_fct(mock_config, category=NamedClass(category), region=NamedClass(region), 
                    process_name=base_process.format(mass=mass), syst=syst, resonant_mass=mass)
        if config_translated_lnN is False or not "log_normal" in config_translated_lnN: 
            continue
            #raise ValueError(config_translated_lnN, mock_config.name, NamedClass(category).name, NamedClass(region).name, 
            #            base_process.format(mass=mass), syst, mass)
        add_lnN_plot_line(ax, config_translated_lnN=config_translated_lnN)

    # print(up_avg, down_avg)
    axs.flatten()[-1].legend(*axs.flatten()[0].get_legend_handles_labels())
    return dict(figure=fig, up_avg=up_avg, down_avg=down_avg)