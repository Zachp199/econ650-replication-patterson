# econ650-replication

Replication package for *The Effect of Adolescent Experience on Labor Market Outcomes: The Case of Height (ECON 650).

## Overview

This replication is based on the following paper: The Effect of Adolescent Experience on Labor Market Outcomes: The Case of Height. It is written by Nicola Persico and Andrew Postlewaite of the University of Pennsylvania and Dan Silverman of the University of Michigan. This paper reviews earning potential in white men based on height. Using two main data sources, Britain's National Child Development Survey (NCDS) and America's National Longitudinal Survey of Youth (NLSY) the authors find a teen premium, where young men who are taller than their peers at age 16 are found to have increased earnings later in life. This replication only uses the NLSY79 data. 

| | |
|---|---|
| The Effect of Adolescent Experience on Labor Market Outcomes: The Case of Height | Nicola Persico, Andrew Postlewaite, Dan Silverman (2004), *Journal of Political Economy* (https://doi.org/10.1086/422566) |
| Replicator | Zachary Patterson |
| Course | ECON 650 |
| Last updated | 2026-12-09 |
| Software | Stata Version 19 (packages estout); R (packages: haven, data.table, fixest, ggplot2, modelsummary, flextable, officer) |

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
│   ├── tables/             <- generated tables 
│   └── figures/            <- generated figures 
└── documentation/
    ├── paper_citation.md   <- full citation + original replication package info
    └── replication_notes.md<- decisions, deviations, and issues encountered
```

## How to reproduce

1. Clone this repository.
2. 2. Download the two NLSY79 extracts and place all of their files in `data/raw/`.
   See `data/README.md` for the exact files, variable lists and download steps.
3. Install dependencies (once):

   Stata:
   ```stata
   ssc install estout
   ```
   R:
   ```r
   install.packages(c("haven", "data.table", "fixest", "ggplot2",
                   "modelsummary", "flextable", "officer"))
```

4. Run **both** master scripts from the repository root, **Stata first**. The R
   code has no cleaning step: it reads `data/derived/analysis_sample.dta`, which
   only the Stata code builds.

**Step 1: Stata**

```stata
cd "path/to/econ650-replication"
do "code/stata/00_master.do"
```

This runs, in order:
1. `01_import_clean.do`: imports both NLSY79 extracts (main and channels),
   merges them on CASE ID, applies the sample restrictions and saves
   `data/derived/analysis_sample.dta`
2. 2. `02_analysis.do`: builds the leave-one-out occupation height and estimates
   Table 7, Panel A, columns 1–7 (all-ages sample). Writes
   `output/tables/table7_panelA.tex`. The full run is logged to
   `output/replication_log.txt`.

**Step 2: R**

```r
source("code/r/00_master.R")
```

This runs, in order:

1. `01_analysis.R`: Table 5 panel B (cols 1–6) and Table 6 (cols 5–6),
   written to `output/tables/table5b.docx` and `output/tables/table6.docx`
2. `02_figures.R`: a new figure of the height coefficients across
   Table 5 panel B, written to `output/figures/figure_height_coefs.png`

Each master script writes its own log: `output/replication_log_stata.txt`
and `output/replication_log_R.txt`.

## Outputs

| Paper exhibit | Produced by | Output file |
|---|---|---|
| Table 7, Panel A, cols 1–7 (NLSY, all ages) | `code/stata/02_analysis.do` | `output/tables/table7_panelA.tex` |
| Table 5, Panel B, cols 1–6 (NLSY) | `code/r/01_analysis.R` | `output/tables/table5b.docx` |
| Table 3, col 8 (NLSY) | same regression as Table 5B col 5 | `output/tables/table5b.docx` |
| Table 6, cols 5–6 (NLSY) | `code/r/01_analysis.R` | `output/tables/table6.docx` |
| New figure: height coefficients, Table 5B | `code/r/02_figures.R` | `output/figures/figure_height_coefs.png` |
| Not replicated | — | All NCDS (UK) results; Tables 1–2; Table 3 cols 5–7; Table 7 cols 8–14; Table A1 |

All outputs are written to `output/`. Expected runtime: 2 minutes.



## Conventions

- Nothing in `data/raw/` is ever modified. All cleaning writes to `data/derived/`.
- All paths in code are relative to the repository root — no absolute paths.
- Data and outputs are not committed to git; the code regenerates them.
- Any deviation from the original paper's methods is recorded in
  `documentation/replication_notes.md`.
