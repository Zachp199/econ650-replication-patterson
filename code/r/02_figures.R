# ============================================================
# File:     02_figures.R
# Purpose:  Figures.
# Inputs:   table5_models (estimated in 01_analysis.R)
# Outputs:  paths$figures/figure1.png
# ============================================================

# Allow this file to run on its own as well as from 00_master.R
if (!exists("paths")) {
  root  <- getwd()
  paths <- list(derived = file.path(root, "data", "derived"),
                tables  = file.path(root, "output", "tables"),
                figures = file.path(root, "output", "figures"),
                code    = file.path(root, "code", "r"))
  library(data.table); library(fixest); library(modelsummary); library(ggplot2)
}
if (!exists("table5_models")) source(file.path(paths$code, "01_analysis.R"))
dir.create(paths$figures, recursive = TRUE, showWarnings = FALSE)

# Shared look for every figure (skipped if already defined elsewhere)
if (!exists("theme_paper")) {
  theme_paper <- theme_minimal(base_size = 11) +
    theme(legend.position    = "bottom",
          panel.grid.minor   = element_blank(),
          panel.grid.major.x = element_blank())
}

# --- Figure 1: height coefficients, Table 5 panel B ---------------------
# Inputs:  table5_models (built in 01_analysis.R)
# Outputs: paths$figures/figure1.png

# Coefficients on height in 1985 and 1981 from all six columns, with 95%
# CIs from robust (HC1) SEs, matching the standard errors in Table 5 panel B
height_terms <- c("height_85" = "Height in 1985",
                  "height_81" = "Height in 1981")

coef_df <- rbindlist(lapply(names(table5_models), function(col) {
  m  <- table5_models[[col]]
  ct <- coeftable(m, vcov = "hetero")[names(height_terms), , drop = FALSE]
  ci <- confint(m, parm = names(height_terms), level = 0.95, vcov = "hetero")
  data.table(column    = col,
             term      = names(height_terms),
             estimate  = ct[, "Estimate"],
             conf.low  = ci[, 1],
             conf.high = ci[, 2])
}))

coef_df[, column := factor(column, levels = names(table5_models))]
coef_df[, term   := factor(term, levels = names(height_terms),
                           labels = height_terms)]
stopifnot(nrow(coef_df) == 12, !anyNA(coef_df$estimate))   # 6 columns x 2 heights

p1 <- ggplot(coef_df, aes(x = column, y = estimate,
                          colour = term, shape = term)) +
  geom_hline(yintercept = 0, linetype = "dashed", colour = "grey50") +
  geom_pointrange(aes(ymin = conf.low, ymax = conf.high),
                  position = position_dodge(width = 0.5)) +
  labs(x = "Table 5, panel B column",
       y = "Coefficient on height (log hourly wage per inch)",
       caption = "Teen height predicts wages, and adding health or weight controls barely changes this.",colour = NULL, shape = NULL) +
  theme_paper

ggsave(file.path(paths$figures, "figure1.png"), p1,
       width = 6, height = 4.5, dpi = 300)