import json
import law
import luigi
import itertools
from collections import OrderedDict
from copy import deepcopy as copy
import os
import numpy as np
import subprocess
from collections import defaultdict
from pathlib import Path

import matplotlib.pyplot as plt
import mplhep

from analysis_tools.utils import import_root, randomize, create_file_dir

from cmt.base_tasks.base import ConfigTaskWithCategory, ConfigTask, ConfigTaskWithRegion
from cmt.base_tasks.plotting import FeatureHistogram, FeatureHistogramWrapper, FeaturePlot

from config.base_config_ZZ import res_mass_ZZ
from config.base_config_ZH import resonant_masses_ZH

"""
law run FeatureHistogramWrapper --version prod_250315 --PrePlot-version prod_250315  --MergeCategorizationStats-version prod_250315 --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-feature-tags base,cat,dnn_nonres --FeatureHistogram-skip-dataset-tags nonDefault,resOnly,resSignal --FeatureHistogram-process-group-name zz \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --workers 4
law run FeatureHistogramWrapper --version prod_250315 --PrePlot-version prod_250315  --MergeCategorizationStats-version prod_250315 --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-feature-tags base,cat,dnn_nonres --FeatureHistogram-skip-dataset-tags nonDefault,resOnly,resSignal --FeatureHistogram-process-group-name plot \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --workers 10
law run FeatureHistogramWrapper --version prod_250315 --PrePlot-version prod_250315  --MergeCategorizationStats-version prod_250315 --config-name bul_${YEAR}_ZttHbb_v12 \
 --category-names ZttHbb_OC90_boosted_bb_boostedTau,ZttHbb_OC90_boosted_bb_HPSTau,ZttHbb_OC90_resolved_1b_HPSTau,ZttHbb_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-feature-tags base,cat,dnn_nonres --FeatureHistogram-skip-dataset-tags nonDefault,resOnly,resSignal --FeatureHistogram-process-group-name plot \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot --workers 10


# ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau
# plots non res
for CATEGORY in ZZ_EC90_boosted_bb_boostedTau ZZ_EC90_boosted_bb_HPSTau ZZ_EC90_resolved_1b_HPSTau ZZ_EC90_resolved_2b_HPSTau; do
./submit_condor.sh \
$(which law) run FeatureHistogramWrapper --version prod_250315 --PrePlot-version prod_250315  --MergeCategorizationStats-version prod_250315 --config-name bul_${YEAR}_ZZ_v12 \
 --category-names $CATEGORY --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeatureHistogram-feature-tags base,cat,dnn_nonres --FeatureHistogram-skip-dataset-tags nonDefault,resOnly,resSignal --FeatureHistogram-process-group-name zz \
  --FeatureHistogram-hide-data False --FeatureHistogram-do-qcd --FeatureHistogram-from-merge-preplot --workers 8
done



law run FeaturePlotWrapper --version prod_250315 --FeatureHistogram-version prod_250315 --PrePlot-version prod_250315  --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZZ_v12 \
 --category-names ZZ_EC90_boosted_bb_boostedTau,ZZ_EC90_boosted_bb_HPSTau,ZZ_EC90_resolved_2b_HPSTau,ZZ_EC90_resolved_1b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeaturePlot-feature-tags base,cat --FeaturePlot-skip-feature-tags blind --FeaturePlot-skip-dataset-tags resOnly,resSignal  --FeaturePlot-process-group-name zz \
 --FeaturePlot-do-qcd  --FeaturePlot-save-png --FeaturePlot-normalize-signals --FeaturePlot-stack --FeaturePlot-hide-data False \
   --workers 5
law run FeaturePlotWrapper --version prod_250315 --FeatureHistogram-version prod_250315 --PrePlot-version prod_250315  --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeaturePlot-feature-tags base,cat --FeaturePlot-skip-feature-tags blind --FeaturePlot-skip-dataset-tags resOnly,resSignal  --FeaturePlot-process-group-name plot \
 --FeaturePlot-do-qcd  --FeaturePlot-save-png --FeaturePlot-normalize-signals --FeaturePlot-stack --FeaturePlot-hide-data False \
   --workers 5
law run FeaturePlotWrapper --version prod_250315 --FeatureHistogram-version prod_250315 --PrePlot-version prod_250315  --MergeCategorizationStats-version prod_241024 --config-name bul_${YEAR}_ZbbHtt_v12 \
 --category-names ZbbHtt_OC90_boosted_bb_boostedTau,ZbbHtt_OC90_boosted_bb_HPSTau,ZbbHtt_OC90_resolved_1b_HPSTau,ZbbHtt_OC90_resolved_2b_HPSTau --region-names etau_os_iso,mutau_os_iso,tautau_os_iso \
 --FeaturePlot-feature-tags base,cat --FeaturePlot-skip-feature-tags blind --FeaturePlot-skip-dataset-tags resOnly,resSignal  --FeaturePlot-process-group-name plot \
 --FeaturePlot-do-qcd  --FeaturePlot-save-png --FeaturePlot-normalize-signals --FeaturePlot-stack --FeaturePlot-hide-data False \
   --workers 5
"""


def qcd_cr_name_to_os(name):
    """ give a QCD CR name, returns the os_iso corresponding name."""
    if "os_iso" in name: return name
    name = name.replace("_inviso", "_iso")
    name = name.replace("_ss", "_os")
    return name

class RunPlots(law.Task):
    """ 
    Plot mode : 
     - SR unblinded plots of base variables
     - SR DNN plots partially blinded, log & non-log (after rebinning)
     - QCD CR plots (if requested)
    How to use : 
        law run RunPlots --PrePlot-version prod_250315 --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot 
    """
    version = luigi.Parameter(description="version of outputs to produce")

    ZZ_categories = law.CSVParameter(default=("ZZ_EC90_boosted_bb_boostedTau","ZZ_EC90_boosted_bb_HPSTau","ZZ_EC90_resolved_2b_HPSTau","ZZ_EC90_resolved_1b_HPSTau"))
    ZbbHtt_categories = law.CSVParameter(default=("ZbbHtt_OC90_boosted_bb_boostedTau","ZbbHtt_OC90_boosted_bb_HPSTau","ZbbHtt_OC90_resolved_1b_HPSTau","ZbbHtt_OC90_resolved_2b_HPSTau"))
    ZttHbb_categories = law.CSVParameter(default=("ZttHbb_OC90_boosted_bb_boostedTau","ZttHbb_OC90_boosted_bb_HPSTau","ZttHbb_OC90_resolved_1b_HPSTau","ZttHbb_OC90_resolved_2b_HPSTau"))

    region_names = law.CSVParameter(default=("etau_os_iso", "mutau_os_iso", "tautau_os_iso"), description="names of regions")
    qcd_region_names = law.CSVParameter(default=tuple("etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso".split(",")), description="names of regions")

    do_ZZ = luigi.BoolParameter(default=True)
    do_ZbbHtt = luigi.BoolParameter(default=True)
    do_ZttHbb = luigi.BoolParameter(default=True)

    do_qcd_CR = luigi.BoolParameter(default=False, description="plots QCD CR and only those !!")
    do_base_variables = luigi.BoolParameter(default=False, description="plot all abse variables (and not only the DNN score)")
    do_DNN = luigi.BoolParameter(default=True, description="plot DNN")
    featureHistogram_feature_tags = law.CSVParameter(default=["base", "cat", "dnn_nonres"], description="Feature tags to use for requiring FeatureHistogram. Default is base,cat,dnn_nonres (but can restrict to eg dnn_nonres only)")
    base_feature_tags = law.CSVParameter(default=["base", "cat"], description="Feature tags for base features")
    dnn_feature_tags = law.CSVParameter(default=["dnn_nonres"], description="Feature tags of the DNN variables to plot. Default=dnn_nonres")

    years = law.CSVParameter(default=("2018", "2017", "2016_HIPM", "2016"))

    mode = luigi.ChoiceParameter(choices=("cards", "plot"))

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
    
    def complete(self): return False
    
    def requires(self):
        r = {}
        common_kwargs = dict(do_qcd=True, propagate_syst_qcd=False, from_merge_preplot=True)
        for year in self.years:
            if self.do_ZZ:
                r[("ZZ", year)] = { 
                    (category_name, region_name) : FeatureHistogram.vreq(self, config_name=f"bul_{year}_ZZ_v12", category_name=category_name, region_name=region_name, skip_dataset_tags=["nonDefault", "resOnly","resSignal"], process_group_name=process_group_name,
                        feature_tags=self.featureHistogram_feature_tags, **common_kwargs) 
                    for category_name in self.ZZ_categories
                    for region_name in self.region_names
                    for process_group_name in ["zz"]
                }
            if self.do_ZbbHtt:
                r[("ZbbHtt", year)] = { 
                    (category_name, region_name) : FeatureHistogram.vreq(self, config_name=f"bul_{year}_ZbbHtt_v12", category_name=category_name, region_name=region_name, skip_dataset_tags=["nonDefault", "resOnly","resSignal"], process_group_name=process_group_name,
                        feature_tags=self.featureHistogram_feature_tags, **common_kwargs) 
                    for category_name in self.ZbbHtt_categories
                    for region_name in self.region_names
                    for process_group_name in ["plot"]
                }
            if self.do_ZttHbb:
                r[("ZttHbb", year)] = { 
                    (category_name, region_name) : FeatureHistogram.vreq(self, config_name=f"bul_{year}_ZttHbb_v12", category_name=category_name, region_name=region_name, skip_dataset_tags=["nonDefault", "resOnly","resSignal"], process_group_name=process_group_name,
                        feature_tags=self.featureHistogram_feature_tags, **common_kwargs) 
                    for category_name in self.ZttHbb_categories
                    for region_name in self.region_names
                    for process_group_name in ["plot"]
                }
        return r

    def run(self):
        r = {}
        if self.do_ZZ:
            for year in self.years:
                config_name = f"bul_{year}_ZZ_v12"
                common_kwargs = dict(config_name=config_name,hide_data=False, stack=True, save_png=True, skip_dataset_tags=["nonDefault", "resOnly","resSignal"])
                def add_plot(tag, param_lambda=lambda **kwargs:dict(), **kwargs):
                    r.update({
                        ("ZZ", year, category_name, region_name, tag) : FeaturePlot.vreq(self, region_name=region_name,  category_name=category_name, **param_lambda(region_name=region_name, category_name=category_name), **(common_kwargs|kwargs))
                        for region_name in self.region_names
                        for category_name in self.ZZ_categories
                    })
                if self.mode == "plot":
                    plot_kwargs = dict()
                    if self.do_base_variables:
                        
                        if self.do_qcd_CR:
                            r.update({
                                ("ZZ", year, category_name, region_name, "ZZ_QCD_CR_baseVars") : FeaturePlot.vreq(self, 
                                    category_name=category_name, region_name=region_name, do_qcd=False, process_group_name="zz", **(common_kwargs),
                                    feature_tags=self.base_feature_tags)
                                for region_name in self.qcd_region_names
                                for category_name in self.ZZ_categories
                            })
                        else:
                            add_plot("base_variables", feature_tags=self.base_feature_tags, skip_feature_tags=["blind"], process_group_name="zz", normalize_signals=True, do_qcd=True)
                    
                    if self.do_DNN:        
                        if self.do_qcd_CR:
                            r.update({
                                ("ZZ", year, category_name, region_name, "QCD_CR") : FeaturePlot.vreq(self, 
                                    category_name=category_name, region_name=region_name, do_qcd=False, process_group_name="zz", **(common_kwargs),
                                    feature_tags=self.dnn_feature_tags,  skip_feature_tags=["dnn_extra"],
                                    blinded=False, merge_bins=True,  merge_bins_signal="zz_sl_signal", merge_bins_region=qcd_cr_name_to_os(region_name), equal_bin_width=True)
                                for region_name in self.qcd_region_names
                                for category_name in self.ZZ_categories
                            })
                        else:
                            #  --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y 
                            add_plot("dnn", feature_tags=self.dnn_feature_tags, skip_feature_tags=["dnn_extra"], process_group_name="zz", normalize_signals=True, do_qcd=True, blinded=True, merge_bins=True, merge_bins_signal="zz_sl_signal", equal_bin_width=True, log_y=False)
                            def log_lambda(region_name, category_name):
                                if "resolved_1b" in category_name: return dict(histogram_minimum=1)
                                elif "resolved_2b" in category_name: return dict(histogram_minimum=0.1)
                                else: return dict()
                            add_plot("dnn_log", feature_tags=self.dnn_feature_tags, skip_feature_tags=["dnn_extra"], process_group_name="zz", normalize_signals=True, do_qcd=True, blinded=True, merge_bins=True, merge_bins_signal="zz_sl_signal", equal_bin_width=True, log_y=True, param_lambda=log_lambda)
                            add_plot("dnn_log", feature_tags=self.dnn_feature_tags, skip_feature_tags=["dnn_extra"], process_group_name="zz", normalize_signals=False, do_qcd=True, blinded=True, merge_bins=True, merge_bins_signal="zz_sl_signal", equal_bin_width=True, log_y=True, param_lambda=log_lambda)
                            # merge_bins_signal=self.merge_bins_signal_template.replace("__MASS__", str(mass))

                    
        def do_all_ZH(tag, signal_name, categories):
            for year in self.years:
                config_name = f"bul_{year}_{tag}_v12"
                common_kwargs = dict(config_name=config_name,hide_data=False, stack=True, save_png=True, skip_dataset_tags=["nonDefault", "resOnly","resSignal"])
                def add_plot(tag, param_lambda=lambda **kwargs:dict(), **kwargs):
                    r.update({
                        (tag, year, category_name, region_name, tag) : FeaturePlot.vreq(self, region_name=region_name,  category_name=category_name, **param_lambda(region_name=region_name, category_name=category_name), **(common_kwargs|kwargs))
                        for region_name in self.region_names
                        for category_name in categories
                    })
                if self.mode == "plot":
                    if self.do_base_variables:
                        
                        if self.do_qcd_CR:
                            r.update({
                                (tag, year, category_name, region_name, tag+"_QCD") : FeaturePlot.vreq(self, category_name=category_name, region_name=region_name, do_qcd=False, process_group_name="plot", **(common_kwargs),
                                                                                                    feature_tags=self.base_feature_tags)
                                for region_name in self.qcd_region_names
                                for category_name in categories
                            })
                        else:
                            add_plot("base_variables", feature_tags=self.base_feature_tags, skip_feature_tags=["blind"], process_group_name="plot", normalize_signals=True, do_qcd=True)
                    
                    if self.do_DNN:  
                        if self.do_qcd_CR:
                            r.update({
                                (tag, year, category_name, region_name, tag+"_QCD") : FeaturePlot.vreq(self, category_name=category_name, region_name=region_name, do_qcd=False, process_group_name="plot", **(common_kwargs),
                                                        feature_tags=self.dnn_feature_tags,  skip_feature_tags=["dnn_extra"],
                                                        blinded=False, merge_bins=True,  merge_bins_signal=signal_name, merge_bins_region=qcd_cr_name_to_os(region_name), equal_bin_width=True)
                                for region_name in self.qcd_region_names
                                for category_name in categories
                            })
                        else:
                            #  --FeaturePlot-merge-bins  --FeaturePlot-hide-data False  --FeaturePlot-blinded --FeaturePlot-do-qcd --FeaturePlot-stack --FeaturePlot-normalize-signals --FeaturePlot-equal-bin-width --FeaturePlot-save-png --FeaturePlot-log-y 
                            dnn_opts = dict(feature_tags=self.dnn_feature_tags, skip_feature_tags=["dnn_extra"], process_group_name="plot",do_qcd=True, blinded=True,
                                merge_bins=True, merge_bins_signal=signal_name, equal_bin_width=True)
                            add_plot("dnn", **dnn_opts,  normalize_signals=True, log_y=False)
                            def log_lambda(region_name, category_name):
                                if "resolved_1b" in category_name: return dict(histogram_minimum=0.1 if "tautau" in region_name else 1)
                                elif "resolved_2b" in category_name: return dict(histogram_minimum=0.1)
                                else: return dict()
                            add_plot("dnn_log", **dnn_opts, normalize_signals=True, log_y=True, param_lambda=log_lambda)
                            add_plot("dnn_log", **dnn_opts, normalize_signals=False, log_y=True, param_lambda=log_lambda)
                            # merge_bins_signal=self.merge_bins_signal_template.replace("__MASS__", str(mass))

                        

        if self.do_ZbbHtt:
            do_all_ZH("ZbbHtt", "zh_zbb_htt_signal", self.ZbbHtt_categories)
        if self.do_ZttHbb:
            do_all_ZH("ZttHbb", "zh_ztt_hbb_signal", self.ZttHbb_categories)
        yield r



class RunPlotsRes(law.Task):
    """ 
    Plot mode : 
     - SR DNN resonant plots partially blinded, log & non-log (after rebinning)
    Takes a long time !
    How to use : 
        law run RunPlots --PrePlot-version prod_250315 --FeatureHistogram-propagate-syst-qcd False --FeatureHistogram-from-merge-preplot  --FeatureHistogram-dataset-names-after-skip NO_STR --FeatureHistogram-hide-data False
    """
    version = luigi.Parameter(description="version of outputs to produce")

    ZZ_categories = law.CSVParameter(default=("ZZ_EC90_boosted_bb_boostedTau","ZZ_EC90_boosted_bb_HPSTau","ZZ_EC90_resolved_2b_HPSTau","ZZ_EC90_resolved_1b_HPSTau"))
    ZbbHtt_categories = law.CSVParameter(default=("ZbbHtt_OC90_boosted_bb_boostedTau","ZbbHtt_OC90_boosted_bb_HPSTau","ZbbHtt_OC90_resolved_1b_HPSTau","ZbbHtt_OC90_resolved_2b_HPSTau"))
    ZttHbb_categories = law.CSVParameter(default=("ZttHbb_OC90_boosted_bb_boostedTau","ZttHbb_OC90_boosted_bb_HPSTau","ZttHbb_OC90_resolved_1b_HPSTau","ZttHbb_OC90_resolved_2b_HPSTau"))

    region_names = law.CSVParameter(default=("etau_os_iso", "mutau_os_iso", "tautau_os_iso"), description="names of regions")
    #qcd_region_names = law.CSVParameter(default=tuple("etau_ss_iso,etau_os_inviso,etau_ss_inviso,mutau_ss_iso,mutau_os_inviso,mutau_ss_inviso,tautau_ss_iso,tautau_os_inviso,tautau_ss_inviso".split(",")), description="names of regions")

    do_ZZ = luigi.BoolParameter(default=True)
    do_ZbbHtt = luigi.BoolParameter(default=False)
    do_ZttHbb = luigi.BoolParameter(default=False)

    masses = law.CSVParameter(default=tuple(), description="Resonant masses to plot")

    #do_qcd_CR = luigi.BoolParameter(default=False, description="plots QCD CR and only those !!")
    do_kinfit = luigi.BoolParameter(default=False)

    years = law.CSVParameter(default=("2018", "2017", "2016_HIPM", "2016"))

    mode = luigi.ChoiceParameter(choices=("cards", "plot"))

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.dataset_kwargs = dict(skip_dataset_tags=["nonDefault", "nonResOnly"])
        self.feature_tags_FeatureHistogram = ["cat", "dnn_res_500bv"]
    
    def complete(self): return False
    
    def requires(self):
        r = {}
        for year in self.years:
            if self.do_ZZ:
                r[("ZZ", year)] = { 
                    (category_name, region_name) : FeatureHistogram.vreq(self, config_name=f"bul_{year}_ZZ_v12", category_name=category_name, region_name=region_name, **self.dataset_kwargs, process_group_name=process_group_name,
                        feature_tags=self.feature_tags_FeatureHistogram, do_qcd=True, propagate_syst_qcd=False) 
                    for category_name in self.ZZ_categories
                    for region_name in self.region_names
                    for process_group_name in ["zz_res"]
                }
            if self.do_ZbbHtt:
                r[("ZbbHtt", year)] = { 
                    (category_name, region_name) : FeatureHistogram.vreq(self, config_name=f"bul_{year}_ZbbHtt_v12", category_name=category_name, region_name=region_name, **self.dataset_kwargs, process_group_name=process_group_name,
                        feature_tags=self.feature_tags_FeatureHistogram, do_qcd=True, propagate_syst_qcd=False) 
                    for category_name in self.ZbbHtt_categories
                    for region_name in self.region_names
                    for process_group_name in ["plot_res"]
                }
            if self.do_ZttHbb:
                r[("ZttHbb", year)] = { 
                    (category_name, region_name) : FeatureHistogram.vreq(self, config_name=f"bul_{year}_ZttHbb_v12", category_name=category_name, region_name=region_name, **self.dataset_kwargs, process_group_name=process_group_name,
                        feature_tags=self.feature_tags_FeatureHistogram, do_qcd=True, propagate_syst_qcd=False) 
                    for category_name in self.ZttHbb_categories
                    for region_name in self.region_names
                    for process_group_name in ["plot_res"]
                }
        return r

    def run(self):
        r = {}

        def do_all_dnn(tag, categories, process_group_name, feature_template, dataset_names_after_skip_template, merge_bins_signal_template, resonant_masses):
            for year in self.years:
                config_name = f"bul_{year}_{tag}_v12"
                common_kwargs = dict(config_name=config_name,hide_data=False, stack=True, save_png=True, skip_dataset_tags=["nonDefault", "nonResOnly", "resSignal"])
                for mass in resonant_masses:
                    def add_plot(tag, param_lambda=lambda **kwargs:dict(), **kwargs):
                        r.update({
                            (tag, year, category_name, region_name, mass) : FeaturePlot.vreq(self, region_name=region_name,  category_name=category_name, **param_lambda(region_name=region_name, category_name=category_name), **(common_kwargs|kwargs))
                            for region_name in self.region_names
                            for category_name in categories
                        })
                    
                    mass_kwargs = dict(dataset_names_after_skip=[x.format(mass=mass) for x in dataset_names_after_skip_template], merge_bins_signal=merge_bins_signal_template.format(mass=mass),
                                       **common_kwargs, normalize_signals=True, do_qcd=True, 
                                       version=f"{self.version}/M{mass}", process_group_name=process_group_name)
                    dnn_kwargs = dict(blinded=True, merge_bins=True,  equal_bin_width=True, feature_names=[feature_template.format(mass=mass)],)
                    add_plot("dnn_log", **mass_kwargs, **dnn_kwargs, log_y=True)
                    add_plot("dnn", **mass_kwargs, **dnn_kwargs)
        
        def do_all_kinfit(tag, categories, process_group_name, feature_template, dataset_names_after_skip_template, merge_bins_signal_template, resonant_masses):
            if not self.do_kinfit: return
            for year in self.years:
                config_name = f"bul_{year}_{tag}_v12"
                common_kwargs = dict(config_name=config_name, stack=True, save_png=True, skip_dataset_tags=["nonDefault", "nonResOnly", "resSignal"])
                for mass in resonant_masses:
                    mass_kwargs = dict(dataset_names_after_skip=[x.format(mass=mass) for x in dataset_names_after_skip_template],
                                       **common_kwargs, normalize_signals=True, do_qcd=True, 
                                       version=f"{self.version}/M{mass}", process_group_name=process_group_name,
                                       hide_data=True)
                    # KinFit
                    if tag == "ZZ":
                        if int(mass) < 1000:
                            features = ["ZZKinFit_mass_res_low"]
                        elif int(mass) < 1500:
                            features = ["ZZKinFit_mass_res"]
                        else:
                            features = ["ZZKinFit_mass_res_high"]
                    else:
                        if int(mass) <= 800:
                            features = ["ZHKinFit_mass_res"]
                        else: features = ["ZHKinFit_highmass_res"]
                    
                    for category_name in categories:
                        for region_name in self.region_names:
                            if "boostedTau" in category_name:
                                if int(mass) < 800: continue
                                if int(mass) < 1000:
                                    rebin, rebin_log = None, 2
                                elif int(mass) < 1500:
                                    rebin, rebin_log = 2, 3
                                else:
                                    rebin, rebin_log = 5, 10
                            elif "boosted_bb_HPSTau" in category_name:
                                if int(mass) < 500: continue
                                if int(mass) < 1000:
                                    rebin, rebin_log = None, 2
                                elif int(mass) < 1500:
                                    rebin, rebin_log = 2, 3
                                else:
                                    rebin, rebin_log = 5, 10
                            else:
                                if int(mass) < 1000:
                                    rebin, rebin_log = None, None
                                elif int(mass) < 1500:
                                    rebin, rebin_log = None, 2
                                else:
                                    rebin, rebin_log = 5, 10
                            if tag != "ZZ" and int(mass) > 800:
                                rebin = 2 if rebin is None else 2*rebin 
                                rebin_log = 3 if rebin_log is None else 2*rebin_log 
                            r[("kinfit", year, category_name, region_name, mass)] = FeaturePlot.vreq(self, region_name=region_name,  category_name=category_name, **(mass_kwargs|dict(feature_names=features, rebin_factor=0 if rebin is None else rebin)))
                            r[("kinfit_log", year, category_name, region_name, mass)] = FeaturePlot.vreq(self, region_name=region_name,  category_name=category_name, **(mass_kwargs|dict(feature_names=features, log_y=True, rebin_factor=0 if rebin_log is None else rebin_log)))
                            


        if self.do_ZZ:
            params = dict(tag="ZZ", categories=self.ZZ_categories, process_group_name="zz_res", feature_template="dnn_ZZbbtt_500bv_M{mass}", dataset_names_after_skip_template=["GluGluToXToZZTo2B2Tau_M{mass}"], merge_bins_signal_template="ggXZZbbtt_M{mass}", resonant_masses=self.masses or res_mass_ZZ)
            do_all_dnn(**params)
            do_all_kinfit(**params)
        if self.do_ZbbHtt: # we do not add the other ZH signal to these plots
            params = dict(tag="ZbbHtt", categories=self.ZbbHtt_categories, process_group_name="plot_res", feature_template="dnn_ZHbbtt_500bv_M{mass}", dataset_names_after_skip_template=["ZprimeToZH_ZToBB_HToTauTau_M{mass}"], merge_bins_signal_template="Zprime_Zh_Zbbhtautau_M{mass}", resonant_masses=self.masses or resonant_masses_ZH)
            do_all_dnn(**params)
            do_all_kinfit(**params)
        if self.do_ZttHbb:
            params = dict(tag="ZttHbb", categories=self.ZttHbb_categories, process_group_name="plot_res", feature_template="dnn_ZHbbtt_500bv_M{mass}", dataset_names_after_skip_template=["ZprimeToZH_ZToTauTau_HToBB_M{mass}"], merge_bins_signal_template="Zprime_Zh_Ztautauhbb_M{mass}", resonant_masses=self.masses or resonant_masses_ZH)
            do_all_dnn(**params)
            do_all_kinfit(**params)

        #print(r)
        yield r
                    
