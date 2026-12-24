library(magrittr)
library(ggplot2)
library(dplyr)
set.seed(42)
ts <- expand.grid(time = 1:12, Group = c("A 组", "B 组", "C 组")) %>%
  mutate(mu = c(rep(c(5, 3.4, .6), each = 12)) + as.numeric(Group) * .2 + time * c(.5, .35, .05),
         lo = mu - .6, hi = mu + .8)
ggplot(ts, aes(time, mu, colour = Group, fill = Group)) +
  geom_ribbon(aes(ymin = lo, ymax = hi), alpha = .16, colour = NA) +
  geom_line(linewidth = .8) +
  geom_point(size = 1.2) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  scale_x_continuous(breaks = 1:12) +
  labs(title = "线-面积图（均值 ± 范围）", x = "时间 (月)", y = "指标值") +
  theme_classic(base_size = 12) +
  theme(legend.position = "top", legend.title = element_blank())
