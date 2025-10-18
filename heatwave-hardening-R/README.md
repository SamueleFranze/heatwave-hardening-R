# Rapid Heatwave Hardening Improves Photosynthetic Efficiency in *Fucus vesiculosus* — R Project

This repository is a minimal, **reproducible** R project organized with the **4Rs** idea (Readable, Reusable, Reproducible, Robust).
It demonstrates a small laboratory-style analysis on how a brief heatwave hardening might change photosynthetic efficiency (proxy: Fv/Fm).

## Repository Structure
```
.
├── data/                # input data (CSV)
├── scripts/             # R scripts and notebooks
├── output/              # figures and result tables created by scripts
└── README.md            # project documentation
```

## How to Run (TL;DR)
Open R (or RStudio) in the project root and run:
```r
source("scripts/01_analysis.R")
```
This will:
1. Read the dataset in `data/temperature_experiment.csv`  
2. Create a summary table and save it to `output/summary_stats.csv`  
3. Run a Welch t-test and save results to `output/t_test_results.txt`  
4. Save a figure `output/fvfm_boxplot.png`  

Everything is relative-path and should run without changes.

## Dependencies
The script installs missing packages if necessary (only on first run). Required CRAN packages:
- `readr`
- `dplyr`
- `ggplot2`

You can also install them manually:
```r
install.packages(c("readr", "dplyr", "ggplot2"))
```

## Data
`data/temperature_experiment.csv` is a tiny demo dataset with the following columns:
- `replicate`: numeric replicate id
- `treatment`: `"control"` or `"hardened"`
- `fvfm`: photosynthetic efficiency proxy (max quantum yield, Fv/Fm; unitless 0–1)

> **Note:** This is synthetic data for assignment purposes only.

## Reproducibility Notes (4Rs)
- **Readable**: small, commented script; clear folder structure.  
- **Reusable**: functions are simple and can be adapted to other data with same columns.  
- **Reproducible**: script sets a seed (for any randomness) and uses relative paths.  
- **Robust**: basic checks for file existence, package installation, and error messages.

## Author & Course
Prepared for coursework submission. Replace this with your name (e.g., *Alessandro Perin*) and course details if required.

## How to Cite/License
This repository is provided for educational purposes. You may adapt freely with attribution.
