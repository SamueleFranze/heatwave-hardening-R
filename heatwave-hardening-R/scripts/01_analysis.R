# scripts/01_analysis.R
# Rapid Heatwave Hardening — minimal analysis pipeline
# This script reads a small dataset and produces a summary table, a t-test, and a figure.

message("---- Heatwave Hardening Analysis (R) ----")

required_pkgs <- c("readr", "dplyr", "ggplot2")

# Install any missing packages (first run only)
to_install <- setdiff(required_pkgs, rownames(installed.packages()))
if (length(to_install) > 0) {
  install.packages(to_install, repos = "https://cloud.r-project.org")
}

library(readr)
library(dplyr)
library(ggplot2)

# Paths (relative)
data_path   <- file.path("data", "temperature_experiment.csv")
out_dir     <- "output"
plot_path   <- file.path(out_dir, "fvfm_boxplot.png")
summary_csv <- file.path(out_dir, "summary_stats.csv")
ttest_txt   <- file.path(out_dir, "t_test_results.txt")

# Basic checks
if (!file.exists(data_path)) {
  stop("Input data not found at ", data_path)
}
if (!dir.exists(out_dir)) dir.create(out_dir, recursive = TRUE)

# Read data
dat <- readr::read_csv(data_path, show_col_types = FALSE)

# Quick sanity checks
stopifnot(all(c("replicate","treatment","fvfm") %in% names(dat)))
if (any(is.na(dat$fvfm))) warning("There are NA values in fvfm.")

# Summary statistics
summary_tbl <- dat %>%
  group_by(treatment) %>%
  summarise(
    n = n(),
    mean_fvfm = mean(fvfm, na.rm = TRUE),
    sd_fvfm = sd(fvfm, na.rm = TRUE),
    .groups = "drop"
  )

readr::write_csv(summary_tbl, summary_csv)

# Welch t-test (does not assume equal variances)
tt <- t.test(fvfm ~ treatment, data = dat, var.equal = FALSE)

capture.output({
  cat("Welch Two Sample t-test for Fv/Fm by treatment\n")
  print(tt)
  cat("\nSummary table:\n")
  print(summary_tbl)
}, file = ttest_txt)

# Plot
p <- ggplot(dat, aes(x = treatment, y = fvfm)) +
  geom_boxplot(outlier.alpha = 0.6) +
  geom_jitter(width = 0.1, alpha = 0.6) +
  labs(
    title = "Fv/Fm by Treatment",
    x = "Treatment",
    y = "Photosynthetic efficiency (Fv/Fm)"
  ) +
  theme_minimal()

ggsave(filename = plot_path, plot = p, width = 7, height = 4.5, dpi = 300)

message("All done. Outputs saved to: ", normalizePath(out_dir))
