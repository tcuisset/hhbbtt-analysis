Compare the MX = 800 GeV samples with MY = 80, 91 (Z-mass reference sample), and
100 GeV using existing `FeatureHistogram` outputs:

```bash
source setup.sh
python3 nicePlots/XToYY/compare_mY.py
```

The default input version is `prod_260830c_catPlot`. Override it with `--version`;
use `--input-base` or `--output-dir` to change paths.

`plots/MX800_MY_comparison_inclusive.pdf` (and PNG) shows the three requested
variables side by side. The directory also contains individual distributions
and category-specific figures, plus `manifest.json` with input paths, yields,
flow contents, and numerical normalization checks.

For each sample, the script sums the eτh, μτh, and τhτh OS-isolated histograms
before normalizing to unit area and dividing by bin width. The inclusive result
sums the four exclusive ZZ EC90 categories before normalization. Bands show MC
statistical uncertainties from sumw2, accounting for the normalization
covariance. Underflow/overflow are excluded and recorded in the manifest.

These are reconstructed shapes **after the existing ZZ EC90 selection**. The
kinematic fit uses the existing Z-mass hypothesis, including for MY = 80/100;
the comparison therefore includes that selection and reconstruction bias.
The input MY91 sample is labelled explicitly as 91 GeV, rather than as a sample
generated with an assumed exact physical Z mass.

Generated figures and the manifest are ignored by git.
