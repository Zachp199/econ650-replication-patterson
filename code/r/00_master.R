# ============================================================
# Project:  econ650-replication
# File:     00_master.R
# Author:   Zachary Patterson
# Created:  2026-11-27
# Purpose:  Runs the full replication end to end.
#
# HOW TO RUN
# Individual working directory with nlsy79_persico and nlsy79_channels 
# must be loaded.
#   From the repository root:
#       source("code/r/00_master.R")
#   or from a terminal:
#       Rscript code/r/00_master.R
#   Every path below is relative to the repository root.
# ============================================================

rm(list = ls())
options(stringsAsFactors = FALSE, scipen = 999)
set.seed(20260813)   # any simulation/bootstrap must be reproducible


# --- Project root -------------------------------------------------------
root <- getwd()
if (!file.exists(file.path(root, "code", "r", "00_master.R"))) {
  stop("Working directory is not the repository root. ",
       "setwd() to the folder containing README.md, then rerun.")
}

paths <- list(
  raw     = file.path(root, "data", "raw"),
  derived = file.path(root, "data", "derived"),
  tables  = file.path(root, "output", "tables"),
  figures = file.path(root, "output", "figures"),
  code    = file.path(root, "code", "r")
)

dir.create(paths$tables, recursive = TRUE, showWarnings = FALSE)
dir.create(paths$figures, recursive = TRUE, showWarnings = FALSE)
# --- Packages -----------------------------------------------------------
pkgs <- c("haven", "data.table", "fixest", "ggplot2", "modelsummary",
          "flextable", "officer")
missing <- setdiff(pkgs, rownames(installed.packages()))
if (length(missing)) {
  stop("Missing packages: ", paste(missing, collapse = ", "),
       "\nInstall with: install.packages(c(",
       paste(sprintf('"%s"', missing), collapse = ", "), "))")
}
invisible(lapply(pkgs, library, character.only = TRUE))

# --- Log ----------------------------------------------------------------
sink(file.path(root, "output", "replication_log.txt"), split = TRUE)
message("Run started: ", Sys.time())

# --- Pipeline -----------------------------------------------------------
source(file.path(paths$code, "01_analysis.R"))
source(file.path(paths$code, "02_figures.R"))

message("Run finished: ", Sys.time())
print(sessionInfo())   # record versions for reproducibility
sink()
