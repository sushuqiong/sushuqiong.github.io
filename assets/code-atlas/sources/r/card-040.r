library(ggplot2); library(ggdist)
set.seed(40)
df <- data.frame(group = factor(rep(c("对照", "低剂量", "高剂量"), each = 60),
                                levels = c("对照", "低剂量", "高剂量")))
df$value <- c(rnorm(60, 10, 2), rnorm(60, 12, 2.2), rnorm(60, 14.5, 2.6))
ggplot(df, aes(group, value, fill = group, colour = group)) +
  stat_halfeye(adjust = .6, width = .5, .width = 0, justification = -.2,
               point_colour = NA, alpha = .5, colour = NA) +
  geom_boxplot(width = .12, outlier.shape = NA, alpha = .95,
               fill = "white", colour = "grey30") +
  stat_dots(side = "left", justification = 1.1, binwidth = .1, alpha = .55) +
  stat_summary(fun = mean, geom = "point", shape = 18, size = 2.4, colour = "grey15") +
  stat_summary(fun.data = mean_se, geom = "errorbar", width = .12,
               linewidth = .45, colour = "grey15") +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  labs(x = NULL, y = "指标值") +
  theme_classic(base_size = 12) + theme(legend.position = "none")
