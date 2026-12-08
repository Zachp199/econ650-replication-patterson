# ============================================================
# File:     01_analysis.R
# Purpose:  Estimation and tables.
# Inputs:   paths$derived/analysis_sample.dta
# Outputs:  paths$tables/table5b.docx, paths$tables/table6.docx
# ============================================================

if (!exists("paths")) {
  root  <- getwd()
  paths <- list(derived = file.path(root, "data", "derived"),
                tables  = file.path(root, "output", "tables"))
  library(data.table); library(fixest); library(modelsummary)
  library(flextable); library(officer)
}

# Table Style Code
save_table_with_lines <- function(tab, file) {
  thick <- officer::fp_border(color = "black", width = 1.5)
  thin  <- officer::fp_border(color = "black", width = 0.75)
  first_stat <- which(tab$body$dataset[[1]] == "Num.Obs.")[1]

  tab <- border_remove(tab)
  tab <- hline_top(tab, part = "header", border = thick)
  tab <- hline_bottom(tab, part = "header", border = thin)
  if (!is.na(first_stat) && first_stat > 1) {
    tab <- hline(tab, i = first_stat - 1, part = "body", border = thin)
  }
  tab <- hline_bottom(tab, part = "body", border = thick)
  tab <- align(tab, j = -1, align = "center", part = "all")
  tab <- autofit(tab)
  save_as_docx(tab, path = file)
}

dat <- haven::read_dta(file.path(paths$derived, "analysis_sample.dta"))

# Confirm row count and unique respondent ID (Part II, item 1)
cat("Number of rows:", nrow(dat), "\n")
stopifnot(length(unique(dat$R0000100)) == nrow(dat))

# Construct variables (Part II, item 2)
# Weight is reported in pounds; convert to kilograms (1 lb = 0.45359237 kg)
lbs_to_kg <- 0.45359237
dat$weight_85 <- dat$R1774000 * lbs_to_kg
dat$weight_85[dat$weight_85 < 0] <- NA   # negative = NLSY missing code
dat$weight_81 <- dat$R0481700 * lbs_to_kg
dat$weight_81[dat$weight_81 < 0] <- NA   # negative = NLSY missing code

# Health limits (1979). Every negative code, including valid skip (-4), is
# treated as missing. This reproduces the paper's 19-man gap between
# columns 1-4 (N = 1,558) and columns 5-6 (N = 1,577) of Table 5 panel B.
dat$health_limit_kind <- dat$R0144900
dat$health_limit_kind[dat$health_limit_kind < 0] <- NA
dat$health_limit_amt  <- dat$R0145000
dat$health_limit_amt[dat$health_limit_amt < 0] <- NA

dat$height_rpi <- 100*(dat$height_81/dat$height_85)

# Estimation samples for Table 5 panel B
#   Columns 1-4: men with valid answers to BOTH 1979 health questions
#   Columns 5-6: full sample (no health variables used)
dat_health <- dat[!is.na(dat$health_limit_kind) & !is.na(dat$health_limit_amt), ]
cat("Health sample (cols 1-4):", nrow(dat_health), "rows\n")

# Run Regressions (Part II, item 3)
table5_models <- list(
  "(1)" = feols(ln_wage_hr ~ height_85 + height_81 + age + mother_yrsschooling + father_yrsschooling + siblingcount + father_professional + mother_professional + factor(region), data = dat_health),
  "(2)" = feols(ln_wage_hr ~ height_85 + height_81 + age + health_limit_kind + factor(region) + mother_yrsschooling + father_yrsschooling + siblingcount + father_professional + mother_professional, data = dat_health),
  "(3)" = feols(ln_wage_hr ~ height_85 + height_81 + age + health_limit_amt + factor(region) + mother_yrsschooling + father_yrsschooling + siblingcount + father_professional + mother_professional, data = dat_health),
  "(4)" = feols(ln_wage_hr ~ height_85 + height_81 + age + health_limit_kind + health_limit_amt + factor(region) + mother_yrsschooling + father_yrsschooling + siblingcount + father_professional + mother_professional, data = dat_health),
  "(5)" = feols(ln_wage_hr ~ height_85 + height_81 + age + mother_yrsschooling + father_yrsschooling + siblingcount + father_professional + mother_professional + factor(region), data = dat),
  "(6)" = feols(ln_wage_hr ~ height_85 + height_81 + age + weight_85 + weight_81 + mother_yrsschooling + father_yrsschooling + siblingcount + father_professional + mother_professional + factor(region), data = dat)
)

# Check: columns 1-4 share one sample, columns 5-6 share another,
# and the gap between them is the men missing a health answer
n5 <- sapply(table5_models, nobs)
print(n5)
stopifnot(length(unique(n5[1:4])) == 1, length(unique(n5[5:6])) == 1)

# F-statistic (joint test that all slopes = 0), robust to match the HC1 SEs
# and Stata's `reg ..., vce(robust)`. modelsummary cannot pull F from fixest,
# so it is computed here and added as an extra row.
f_stats <- sapply(table5_models, function(m)
  sprintf("%.2f", fitstat(m, "wald", vcov = "hetero")$wald$stat))
f_row <- data.frame(term = "F-statistic", as.list(f_stats), check.names = FALSE)

# --- Table 5, panel B: past health and weight ---------------------------
table5b <- modelsummary(
  table5_models,
  title    = "Table 5 panel B columns 1–6",
  vcov     = "HC1",
  coef_map = c(
    "height_85"         = "Height in 1985",
    "height_81"         = "Height in 1981",
    "age"               = "Age in 1996",
    "health_limit_kind" = "Health limits kind of work (1979)",
    "health_limit_amt"  = "Health limits amount of work (1979)",
    "weight_85"         = "Weight in 1985 (kg)",
    "weight_81"         = "Weight in 1981 (kg)"
  ),
  gof_map  = c("nobs", "adj.r.squared"),
  add_rows = f_row,
  output   = "flextable"
)
save_table_with_lines(table5b, file.path(paths$tables, "table5b.docx"))

# Run Regressions Part II, item 4

table6_models <- list(
  "(5)" = feols(ln_wage_hr ~ height_81 + age + factor(region) + mother_yrsschooling + father_yrsschooling + siblingcount + father_professional + mother_professional, data = dat),
  "(6)" = feols(ln_wage_hr ~ height_81 + height_rpi + age + mother_yrsschooling + father_yrsschooling + siblingcount + father_professional + mother_professional + factor(region), data = dat)
)

# --- Table 6, columns 5-6: ----------------------------

f_stats6 <- sapply(table6_models, function(m)
  sprintf("%.2f", fitstat(m, "wald", vcov = "hetero")$wald$stat))
f_row6 <- data.frame(term = "F-statistic", as.list(f_stats6), check.names = FALSE)
table6 <- modelsummary(
  table6_models,
  title    = "Table 6 columns 5–6",
  vcov     = "HC1",
  coef_map = c(
    "height_81"         = "Height in 1981",
    "height_rpi"        = "Height relative percentage index"
  ),
  gof_map  = c("nobs", "adj.r.squared"),
  add_rows = f_row6,
  output   = "flextable"
)
save_table_with_lines(table6, file.path(paths$tables, "table6.docx"))

# --- Comparison with the original paper ---------------------------------
# Record any coefficient that does not match the published value in
# documentation/replication_notes.md, with your best explanation.
#
# Table 5 panel B sample sizes: this replication 1,525 (cols 1-4) and
# 1,544 (cols 5-6) vs. paper 1,558 and 1,577. The 19-man gap between the
# two samples matches the paper exactly; the  33-person shortfall is
# consistent with replication differences from earlier. 