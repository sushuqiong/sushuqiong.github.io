library(survival); library(survminer)
set.seed(26)
n <- 240
group <- rep(c("低风险", "高风险"), each = n / 2)
time <- rexp(n, rate = ifelse(group == "高风险", .055, .03))
status <- rbinom(n, 1, .75)
d <- data.frame(time, status, group)
fit <- survfit(Surv(time, status) ~ group, data = d)
ggsurvplot(fit, data = d, pval = TRUE, conf.int = TRUE,
           risk.table = TRUE, xlab = "随访月数", ylab = "无进展生存率",
           palette = c("#3c6e9e", "#c4713f"), legend.title = "")
