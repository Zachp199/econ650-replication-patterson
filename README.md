# econ650-replication

Replication package for [Height on Labor Market Outcomes] (ECON 650).

## Overview

This replication is based on the following paper: The Effect of Adolescent Experience on Labor Market Outcomes: The Case of Height. It is written by Nicoca Persico and Andrew Postlewaite of the University of Pennsylvania and Dan Silverman of the University of Michigan. This paper reviews earning potential in white men based on height. Using two main data sources, Britain's National Child Development Survey (NCDS) and America's National Longitudinal Survey of Youth (NLSY) the authors find a teen premium, where young men who are taller than their peers at age 16 are found to have increased earnings later in life. This replication only uses the NLSY79 data. 


| The Effect of Adolescent Experience on Labor Market Outcomes: The Case of Height | [Nicola Persico, Andrew Postlewaite, Dan Silverman (2004), *Journal of Political Economy* (https://doi.org/10.1086/422566) |
| Replicator | Zachary Patterson |
| Course | ECON 650 |
| Last updated | 2026-09-14 |
| Software | Stata Version 19 |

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
│   ├── stata/              <- 00_master.do runs everything
│   └── r/                  <- 00_master.R runs everything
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
3. Run **one** of the following from the repository root:

**Stata**

```stata
do "code/stata/00_master.do"
```

**R**

```r
source("code/r/00_master.R")
```

Both master scripts set the working directory to the repository root and run
`01_import_clean` → `02_analysis` → `03_figures` in order. All outputs are
written to `output/`. Expected runtime: [X minutes].

## Conventions

- Nothing in `data/raw/` is ever modified. All cleaning writes to `data/derived/`.
- All paths in code are relative to the repository root — no absolute paths.
- Data and outputs are not committed to git; the code regenerates them.
- Any deviation from the original paper's methods is recorded in
  `documentation/replication_notes.md`.
