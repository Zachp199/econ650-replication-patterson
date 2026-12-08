# econ650-replication

Replication package for [Height on Labor Market Outcomes] (ECON 650).

## Overview

This replication is based on the following paper: The Effect of Adolescent Experience on Labor Market Outcomes: The Case of Height. It is written by Nicoca Persico and Andrew Postlewaite of the University of Pennsylvania and Dan Silverman of the University of Michigan. This paper reviews earning potential in white men based on height. Using two main data sources, Britain's National Child Development Survey (NCDS) and America's National Longitudinal Survey of Youth (NLSY) the authors find a teen premium, where young men who are taller than their peers at age 16 are found to have increased earnings later in life. This replication only uses the NLSY79 data. 


| The Effect of Adolescent Experience on Labor Market Outcomes: The Case of Height | [Nicola Persico, Andrew Postlewaite, Dan Silverman (2004), *Journal of Political Economy* (https://doi.org/10.1086/422566) |
| Replicator | Zachary Patterson |
| Course | ECON 650 |
| Last updated | 2026-12-07 |
| Software | Stata Version 19; R (packages: haven, data.table, fixest, ggplot2, modelsummary, flextable, officer) |

## Repository structure

```
econ650-replication/
├── README.md               <- this file
├── AI_USE.md               <- disclosure of AI assistance
├── .gitignore
├── data/
│   ├── README.md           <- data sources, access, and provenance
│   ├── raw/                <- original, never edited (not tracked by git)
│   └── derived/            <- analysis-ready files built by the code (not tracked)
├── code/
│   ├── stata/              <- 00_master.do builds the data (run first)
│   └── r/                  <- 00_master.R runs the tables and figures (run second)
├── output/
│   ├── tables/             <- generated tables (not tracked)
│   └── figures/            <- generated figures (not tracked)
└── documentation/
    ├── paper_citation.md   <- full citation + original replication package info
    └── replication_notes.md<- decisions, deviations, and issues encountered
```

## How to reproduce

1. Clone this repository.
2. Place the raw data files in `data/raw/`.
3. Install the R packages if needed:

```r
install.packages(c("haven", "data.table", "fixest", "ggplot2",
                   "modelsummary", "flextable", "officer"))
```

4. Run **both** master scripts from the repository root, **Stata first**. The R
   code has no cleaning step: it reads `data/derived/analysis_sample.dta`, which
   only the Stata code builds.

**Step 1: Stata**

```stata
do "code/stata/00_master.do"
```

This runs, in order:
1. `01_import_clean.do`: imports the NLSY79 extract, applies the sample
   restrictions and saves `data/derived/analysis_sample.dta`
2. `02_analysis.do`: Stata estimation and tables

**Step 2: R**

```r
source("code/r/00_master.R")
```

This runs, in order:
1. `01_analysis.R`: Table 5 panel B and Table 6 (`output/tables/`)
2. `02_figures.R`: Figure 1 (`output/figures/`)

All outputs are written to `output/`. Expected runtime: [2 minutes].

## Conventions

- Nothing in `data/raw/` is ever modified. All cleaning writes to `data/derived/`.
- All paths in code are relative to the repository root — no absolute paths.
- Data and outputs are not committed to git; the code regenerates them.
- Any deviation from the original paper's methods is recorded in
  `documentation/replication_notes.md`.
