# Repository Guidelines

## Project Structure & Module Organization

This repository contains the analysis-specific layer for the `ZZ -> bbtautau` and `ZH -> bbtautau` workflows. 
Dataset, process, category, feature, and systematic definitions belong in `config/`.
Exploratory notebooks and one-off investigations belong in `nicePlots/` or `studies/`.
Campaign recipes are kept as `.sh` files in `ToRun/`, they are not designed to be executed directly but rather as documentation of the `law` commands used for that campaign. Most recent campaigns are kept in `ToRun/ZZ` (which also covers ZH despite its name).

The framework engine is the `nanoaod_base_analysis/` git submodule (called NBA). It is based on `law`, a workflow management software itself based on `luigi`. 

## Workflow orchestration
Running the framework proceeds as follows:
 - `law run SomeTask --parameter1 something ...` is invoked on the CLI
 - law/luigi will build the corresponding task according to CLI options (according to search patterns, commonly used tasks are in `nanoaod_base_analysis/cmt/base_tasks`) 
 - the dependencies of the task will be resolved, building a task graph
 - execution then begins (unless some kind of dry-run has been requested, eg with `--print-status 1`)

## Common tasks
The standard workflow consists of the following *real* tasks (ie that are really run, they are located in `nanoaod_base_analysis/cmt/base_tasks`):
 - `PreprocessRDF`: RDataFrame-based task opening input NanoAOD files and running a first processing and filtering step, saving intermediate ntuples
 - `Categorization`: second RDataFrame task, takes as input the PreprocessRDF output, typically applies category-specific selections and saves intermediate ntuples (similar to PreprocessRDF)
 - `DNNInference`: does inference of the DNNs on Categorization ouput. Usually not persisted.
 - `JoinDNNInference`: performs a TTree friend *join* to add DNN branches to the `Categorization` trees (for technical reason DNNInference cannot do this). Usually not persisted
 - `MergeCategorization`: performs TTree merging with hadd/haddnano to reduce the number of files. Uses JoinDNNInference as input, or occasionally Categorization (when no DNN is needed)
 - `PrePlot`: third RDataFrame-based task that opens `MergeCategorization` output and builds histograms (at least one per dataset)
 - `FeatureHistogram`: Combines `PrePlot` outputs from all datasets (and control regions for data-driven ABCD background estimation) and merges them appropriately, normalizing Monte Carlo and computing ABCD background predictions. The output are histograms in ROOT format that are ready-to-plot.
 - `FeaturePlot`: Makes PNG and PDF plots from `FeatureHistogram` output. Seldom used anymore, replaced by custom matplotlib-based notebooks.

Task output goes to `/grid_mnt/data__data.polcms/cms/cuisset/cmt/TaskName` by default.

## RDataFrame-based tasks
The NBA framework permits `PreprocessRDF`, `Categorization` and `PrePlot` to run "RDF modules", which are python classes that use the RDataFrame object to define new branches and apply filters. The RDF modules are configured from a YAML file in `config` (for example `config/modulesrdf_cat_light.yaml`), defining the order in which modules are initialized and their parameters.
~~~yaml
someModuleName: # arbitrary name
    name: lumiFilterRDF # name of python function in file below, that should return a module object when called
    path: Base.Filters.lumiFilter # path to python file: `nanoaod_base_analysis/data/cmssw/CMSSW_15_0_3/src/Base/Filters/python/lumiFilter.py`
    parameters:
        year: self.config.year
anotherModule:
    ...
~~~
The modules themselves live in a CMSSW release area in `nanoaod_base_analysis/data/cmssw/CMSSW_15_0_3/src`.
Modules use RDataFrame through PyROOT bindings, making use of C++ JIT expressions built from Python. Most modules have accompanying C++ ahead-of-time compiled code (living in `interface` and `src` folders siblings to `python` folder).

The RDataFrame tasks pattern is:
 - CLI -> law invokes the task (PreprocessRDF or similar), possibly as dependency
 - the task reads the `modulesrdf.yaml` config according to CLI options
 - for each module in yaml, the corresponding Python function in the CMSSW area is called, calling the module `__init__` with the options from yaml
 - Each `__init__` will typically JIT-parse the headers for preparing calls to the ahead-of-time compiled code, and other preparation tasks
 - Then the task creates the RDataFrame object
 - for each RDF-module, the `run` function is called with the dataframe, which will call `Define` (and `Filter`) to create new branches. This step only builds the computation graph from JIT-ed expressions.
 - after every RDF-module has been processed, the task calls `df.Snapshot` which actually triggers processing of events and saving them to an output file (PrePlot has a similar behaviour but makes histograms instead of Snapshot). During Snapshot, the execution happens entirely in C++

Most analysis-specific RDF modules are in `nanoaod_base_analysis/data/cmssw/CMSSW_15_0_3/src/Tools/Tools/python/`


## Setup, Build, and Development Commands
Run `source setup.sh` to source the environment, before running any command. Under the hood, it updates the `PATH` and sets up the CMSSW environment.
Run `law index --verbose` when creating a new law Task to refresh the index.
Run `scram b` from `nanoaod_base_analysis/data/cmssw/CMSSW_15_0_3/src` to rebuild CMSSW C++ components when RDF-module code changes.
- `law run PreprocessRDF --version test_<topic> --config-name ul_2018_ZZ_v12 --dataset-name <small_dataset> --category-name base_selection --branch 0` is a suitable focused smoke run that will run only one file. Adapt established commands in `ToRun/testing/` or analysis-specific scripts rather than launching a full campaign immediately.

## Gotchas
 - The framework relies on the ROOT/cling C++ interpreter, which has a global state. Thus variable names must be unique throughout the execution of a process (which could span many tasks). This can cause issues when eg running twice the same RDF-module with different parameters. Though it can also save startup cost by re-using JIT compiled expressions, but ensure it does not break reproducibility.
 - Changes in AOT-compiled C++ (in `.h` & `.cpp`) need to call `scram b` to compile. Changes to python files (including C++ embedded in Python for JIT) do not need to.


## Testing Guidelines

There is no testing suite. Testing is done by running a small-scale task that involves the changed code (for example running `law run PreprocessRDF` on one file of one dataset.
Do not commit generated ROOT files, plots, logs, caches, or production outputs.

