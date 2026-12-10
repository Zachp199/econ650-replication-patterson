# Paper and Source Materials

## Full citation

Persico, Nicola, Andrew Postlewaite, and Dan Silverman. 2004. "The Effect of
Adolescent Experience on Labor Market Outcomes: The Case of Height." *Journal
of Political Economy* 112 (5): 1019–1053. https://doi.org/10.1086/422566

**BibTeX**

```bibtex
@article{persico_postlewaite_silverman_2004,
  author  = {Persico, Nicola and Postlewaite, Andrew and Silverman, Dan},
  title   = {The Effect of Adolescent Experience on Labor Market Outcomes:
             The Case of Height},
  journal = {Journal of Political Economy},
  year    = {2004},
  volume  = {112},
  number  = {5},
  pages   = {1019--1053},
  doi     = {10.1086/422566}
}
```

## Links

| Item | Link |
|---|---|
| Published article | https://doi.org/10.1086/422566 (JSTOR: https://www.jstor.org/stable/10.1086/422566) |
| Working paper / ungated version | Persico, Postlewaite, and Silverman (2003), PIER Working Paper 03-036, University of Pennsylvania; also NBER Working Paper 10522 (2004), https://www.nber.org/papers/w10522 |
| Original replication package | None published. The article predates the journal's data-archive requirement, and no code or data were posted. |
| Online appendix | None. The only appendix (Table A1) is printed in the article, pp. 1050–1051. |

## What is being replicated

Only the NLSY79 (U.S.) results are replicated. The NCDS (U.K.) data are not used.

| Exhibit in original | Reproduced here as | Status |
|---|---|---|
| Table 3, col. 8 (NLSY) | Same regression as Table 5 panel B, col. 5, in `output/tables/table5b.docx` | [exact / close / differs]. N = 1,544 vs. 1,577 |
| Table 5, panel B, cols. 1–6 (NLSY) | `output/tables/table5b.docx` | [exact / close / differs]. N = 1,525 / 1,544 vs. 1,558 / 1,577; the 19-observation gap between samples matches |
| Table 6, cols. 5–6 (NLSY) | `output/tables/table6.docx` | [exact / close / differs]. N = 1,544 vs. 1,577 |
| Table 7, panel A, cols. 1–7 (NLSY, all ages) | `output/tables/table7_panelA.rtf` | [exact / close / differs]. N = [from log] vs. 1,485 |
| — (new figure, not in original) | `output/figures/figure_height_coefs.png` | Coefficients on height in 1981 and 1985 across Table 5 panel B, with 95% CIs |
| Not replicated | — | All NCDS results; Tables 1, 2 and 4; Table 3 cols. 1–7; Table 7 cols. 8–14 and panel B; Table A1; Figure 1 |

## Original package contents

The authors did not release a replication package. No code, extract, or
variable list is available, so every step was rebuilt from the article:
variable choices come from the text, the table notes and the footnotes
(especially fn. 8, 13, 23–25 and the notes to Tables 2, 3 and 7). Details the
paper leaves unstated, such as the exact NLSY79 variables, the definition of
"white," the handling of missing parental occupation, and the treatment of the
NLSY military oversample, are documented as replication choices in
`documentation/replication_notes.md`.

## Data citations

Bureau of Labor Statistics, U.S. Department of Labor. *National Longitudinal
Survey of Youth 1979 cohort, 1979–2022 (rounds 1–30)*. Produced and
distributed by the Center for Human Resource Research (CHRR), The Ohio State
University. Columbus, OH: [release year]. Extracted with NLS Investigator,
https://www.nlsinfo.org/investigator, on October 1, 2026 (`nlsy79_persico`)
and October 25, 2026 (`nlsy79_channels`).