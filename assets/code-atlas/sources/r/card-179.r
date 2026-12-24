library(survival); library(ggplot2); library(patchwork); library(dplyr)
set.seed(281)
n <- 220
d <- data.frame(group = factor(sample(c("高危组", "低危组"), n, TRUE,
                                      prob = c(.45, .55))))
d$time <- rexp(n, rate = ifelse(d$group == "高危组", .055, .025))
d$status <- rbinom(n, 1, .75)
fit <- survfit(Surv(time, status) ~ group, data = d)
XMAX <- 120
tt <- seq(0, XMAX, by = 24)
km <- data.frame(time = fit$time, surv = fit$surv,
                 strata = rep(sub("^group=", "", names(fit$strata)), fit$strata))
p_km <- ggplot(km, aes(time, surv, colour = strata)) +
  geom_step(linewidth = .9) +
  scale_colour_manual(values = c("高危组" = "#c4713f", "低危组" = "#3c6e9e")) +
  scale_x_continuous(limits = c(0, XMAX), breaks = tt, expand = c(.01, 0)) +
  scale_y_continuous(labels = scales::percent) +
  labs(x = NULL, y = "生存率", colour = NULL) +
  theme_classic(base_size = 11) +
  theme(legend.position = c(.82, .86), legend.background = element_rect(fill = "white", colour = NA))
rt <- summary(fit, times = tt, extend = TRUE)
risk <- data.frame(strata = sub("^group=", "", as.character(rt$strata)),
                   time = rt$time, n = rt$n.risk)
p_rt <- ggplot(risk, aes(time, strata, colour = strata)) +
  geom_text(aes(label = n), size = 3.3, show.legend = FALSE) +
  scale_colour_manual(values = c("高危组" = "#c4713f", "低危组" = "#3c6e9e")) +
  scale_x_continuous(limits = c(0, XMAX), breaks = tt) +
  labs(title = "风险人数 Number at risk", x = "随访时间 (月)", y = NULL) +
  theme_classic(base_size = 10) +
  theme(axis.line.y = element_blank(), axis.ticks.y = element_blank(),
        plot.title = element_text(size = 9.5, colour = "grey30"))
p_km / p_rt + plot_layout(heights = c(3.4, 1))
