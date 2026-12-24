library(survival); library(survminer); library(ggplot2); library(dplyr)
set.seed(281)
n <- 220
d <- data.frame(group = factor(sample(c("高危组", "低危组"), n, TRUE, prob = c(.45, .55)),
                               levels = c("低危组", "高危组")))
d$time <- rexp(n, rate = ifelse(d$group == "高危组", .055, .025))
d$status <- rbinom(n, 1, .75)
fit <- survfit(Surv(time, status) ~ group, data = d)
km <- surv_summary(fit, data = d)
pval <- surv_pvalue(fit, data = d)$pval
plab <- if (pval < 0.001) "log-rank P < 0.001" else sprintf("log-rank P = %.3f", pval)
ggplot(km, aes(time, surv, colour = strata, fill = strata)) +
  geom_ribbon(aes(ymin = lower, ymax = upper), alpha = .12, colour = NA) +
  geom_step(linewidth = .85) +
  geom_point(data = filter(km, n.censor > 0), shape = 3, size = 1.8, show.legend = FALSE) +
  annotate("text", x = max(km$time) * .04, y = .10, hjust = 0, label = plab, size = 3.6) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f")) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f")) +
  scale_y_continuous(limits = c(0, 1), labels = scales::percent) +
  labs(x = "随访时间 (月)", y = "总生存率") +
  theme_classic() + theme(legend.position = "top", legend.title = element_blank())
