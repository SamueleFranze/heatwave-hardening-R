# Reproduction Guide

## Run from R console (no RStudio required)
```r
# set working directory to the project root
# e.g., setwd("/path/to/heatwave-hardening-R")
source("scripts/01_analysis.R")
```

### Expected outputs (created in `output/`):
- `summary_stats.csv`
- `t_test_results.txt`
- `fvfm_boxplot.png`

If you see missing package errors, install them with:
```r
install.packages(c("readr","dplyr","ggplot2"))
```
