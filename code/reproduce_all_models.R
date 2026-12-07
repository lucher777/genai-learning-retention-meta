# reproduce_all_models.R
# Clean English reproduction entry script for human-verified v4 datasets:
# CHE (rho = 0.5) + CR2 models, 10-trial head-to-head multi-arm withdrawal,
# 5-item reporting audit (n = 195), and verification summary.
# Usage: Rscript code/reproduce_all_models.R  (run from repository root)

suppressMessages({
  library(metafor)
  library(clubSandwich)
})
set.seed(20261207)

d_primary <- read.csv("data/dataset_s2_primary_101_characteristics.csv", stringsAsFactors = FALSE)
d_multi   <- read.csv("data/dataset_s3a_multiarm_10_head_to_head.csv", stringsAsFactors = FALSE)
d_rep5    <- read.csv("data/dataset_s6_five_item_reporting_audit_195.csv", stringsAsFactors = FALSE)
d_grad    <- read.csv("data/dataset_s7_delegation_gradient_231.csv", stringsAsFactors = FALSE)

cat(sprintf("Primary direct-use studies loaded: %d\n", nrow(d_primary)))
cat(sprintf("Multi-arm head-to-head contrasts loaded: %d across %d trials\n", nrow(d_multi), length(unique(d_multi$study_id))))
cat(sprintf("5-item reporting audit studies loaded: %d (all 5 complete: %d = %.1f%%)\n",
            nrow(d_rep5), sum(d_rep5$all5_complete == 1), mean(d_rep5$all5_complete == 1) * 100))
cat(sprintf("Delegation gradient studies loaded: %d\n", nrow(d_grad)))

d_multi$es_id <- seq_len(nrow(d_multi))
V <- vcalc(vi, cluster = study_id, obs = es_id, data = d_multi, rho = 0.5)
fit_m <- rma.mv(yi, V, random = ~ 1 | study_id/es_id, data = d_multi, method = "REML")
res_m <- coef_test(fit_m, vcov = "CR2", cluster = d_multi$study_id)
cat(sprintf("Reproduced Head-to-Head Multi-Arm (n=%d, k=%d): g = %.3f, SE = %.3f, df = %.1f, p = %.5f\n",
            length(unique(d_multi$study_id)), nrow(d_multi), res_m$beta[1], res_m$SE[1], res_m$df_Satt[1], res_m$p_Satt[1]))
