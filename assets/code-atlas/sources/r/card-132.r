library(magrittr)
library(ggplot2)
library(dplyr)
set.seed(71)
df <- data.frame(
  t = rep(1:24, each = 60),
  v = rep(1:24, each = 60) * .35 + 5 + rnorm(24 * 60, 0, 1.2) +
    rep(sin(1:24 / 3) * 1.2, each = 60))
q <- df %>% group_by(t) %>%
  summarise(q05 = quantile(v, .05), q25 = quantile(v, .25), q50 = median(v),
            q75 = quantile(v, .75), q95 = quantile(v, .95), .groups = "drop")
ggplot(q, aes(t)) +
  geom_hline(yintercept = mean(q$q50), colour = "grey70", linewidth = .35, linetype = "22") +
  geom_ribbon(aes(ymin = q50, ymax = q75), fill = "#9dbfd8", alpha = .9) +
  geom_ribbon(aes(ymin = q75, ymax = q95), fill = "#5d8fb5", alpha = .85) +
  geom_ribbon(aes(ymin = 2 * q50 - q75, ymax = q50), fill = "#e0b9a1", alpha = .9) +
  geom_ribbon(aes(ymin = 2 * q50 - q95, ymax = 2 * q50 - q75), fill = "#c4713f", alpha = .8) +
  geom_line(aes(y = q50), colour = "grey15", linewidth = .75) +
  scale_x_continuous(breaks = seq(2, 24, 4)) +
  labs(title = "指标随时间的中位数与分位带", x = "时间 (小时)", y = "测量值") +
  theme_classic(base_size = 12) +
  theme(plot.title = element_text(face = "bold", size = 14))
