library(metafor)
library(metadat)

dir.create("results", showWarnings = FALSE)
dir.create("figures", showWarnings = FALSE)

dat <- dat.egger2001

dat_es <- escalc(
  measure = "OR",
  ai = ai,
  bi = n1i - ai,
  ci = ci,
  di = n2i - ci,
  data = dat
)

res_early <- rma.peto(ai = ai, n1i = n1i, ci = ci, n2i = n2i, data = dat, subset = 1:7)
res_limit2 <- rma.peto(ai = ai, n1i = n1i, ci = ci, n2i = n2i, data = dat, subset = c(1:7, 14))
res_all_peto <- rma.peto(ai = ai, n1i = n1i, ci = ci, n2i = n2i, data = dat)

res_re <- rma(yi, vi, data = dat_es, method = "REML")
res_egger <- regtest(res_re, model = "rma")
res_tf <- trimfill(res_re)

model_summaries <- data.frame(
  model = c("early_peto", "limit2_peto", "all_peto", "reml_all", "trimfill_all"),
  k = c(res_early$k, res_limit2$k, res_all_peto$k, res_re$k, res_tf$k),
  log_or = c(res_early$b[[1]], res_limit2$b[[1]], res_all_peto$b[[1]], res_re$b[[1]], res_tf$b[[1]]),
  ci_lb_log = c(res_early$ci.lb, res_limit2$ci.lb, res_all_peto$ci.lb, res_re$ci.lb, res_tf$ci.lb),
  ci_ub_log = c(res_early$ci.ub, res_limit2$ci.ub, res_all_peto$ci.ub, res_re$ci.ub, res_tf$ci.ub),
  or = exp(c(res_early$b[[1]], res_limit2$b[[1]], res_all_peto$b[[1]], res_re$b[[1]], res_tf$b[[1]])),
  ci_lb_or = exp(c(res_early$ci.lb, res_limit2$ci.lb, res_all_peto$ci.lb, res_re$ci.lb, res_tf$ci.lb)),
  ci_ub_or = exp(c(res_early$ci.ub, res_limit2$ci.ub, res_all_peto$ci.ub, res_re$ci.ub, res_tf$ci.ub)),
  p_value = c(res_early$pval, res_limit2$pval, res_all_peto$pval, res_re$pval, res_tf$pval)
)

write.csv(model_summaries, "results/model_summaries.csv", row.names = FALSE)

summary_lines <- c(
  "# Results Summary",
  "",
  sprintf("- Early trials only: OR = %.2f, 95%% CI [%.2f, %.2f], k = %d.", model_summaries$or[1], model_summaries$ci_lb_or[1], model_summaries$ci_ub_or[1], model_summaries$k[1]),
  sprintf("- Early trials plus LIMIT-2: OR = %.2f, 95%% CI [%.2f, %.2f], k = %d.", model_summaries$or[2], model_summaries$ci_lb_or[2], model_summaries$ci_ub_or[2], model_summaries$k[2]),
  sprintf("- All trials with Peto's method: OR = %.2f, 95%% CI [%.2f, %.2f], k = %d.", model_summaries$or[3], model_summaries$ci_lb_or[3], model_summaries$ci_ub_or[3], model_summaries$k[3]),
  sprintf("- Random-effects model: OR = %.2f, 95%% CI [%.2f, %.2f], I2 = %.1f%%, tau2 = %.3f.", model_summaries$or[4], model_summaries$ci_lb_or[4], model_summaries$ci_ub_or[4], res_re$I2, res_re$tau2),
  sprintf("- Egger's test: z = %.2f, p = %.4g.", res_egger$zval, res_egger$pval),
  sprintf("- Trim-and-fill imputed %d studies and shifted the pooled estimate to OR = %.2f, 95%% CI [%.2f, %.2f].", res_tf$k0, model_summaries$or[5], model_summaries$ci_lb_or[5], model_summaries$ci_ub_or[5])
)

writeLines(summary_lines, "results/results_summary.md")

png("figures/funnel_plot.png", width = 1200, height = 900, res = 150)
funnel(res_re, main = "Funnel Plot: Magnesium Trials")
dev.off()

png("figures/forest_plot.png", width = 1200, height = 900, res = 150)
forest(res_re, slab = paste(dat$study, dat$year), atransf = exp, xlab = "Odds Ratio")
dev.off()
