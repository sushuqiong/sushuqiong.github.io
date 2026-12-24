library(ggplot2); library(dplyr)
set.seed(44)
sg <- data.frame(
  sub = rep(c("年龄<60", "年龄≥60", "男性", "女性", "早期", "晚期"), 1),
  HR = c(.72, .85, .68, .9, .65, .88),
  lo = c(.52, .66, .5, .7, .45, .68),
  hi = c(.99, 1.1, .92, 1.15, .94, 1.14),
  P_int = c(.38, .38, .21, .21, .09, .09))
sg$grp <- rep(c("年龄", "性别", "分期"), each = 2)
ggplot(sg, aes(HR, sub)) +
  geom_vline(xintercept = 1, linetype = "22", colour = "grey55") +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = .15, colour = "grey35",
                orientation = "y") +
  geom_point(size = 2.8, shape = 22, fill = "#3c6e9e", colour = "grey20") +
  geom_text(aes(x = 1.5, label = sprintf("P交互=%.2f", P_int)), size = 3, hjust = 0) +
  labs(x = "HR (95% CI)", y = NULL) +
  theme_classic()
