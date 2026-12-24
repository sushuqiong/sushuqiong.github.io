library(ggplot2); library(ggpubr)
set.seed(54)
df <- data.frame(
  main_group = rep(c("A", "B"), each = 60),
  sub_group = rep(rep(c("对照", "低", "高"), each = 20), 2))
df$value <- rnorm(120, ifelse(df$main_group == "A", 10, 13), 2)
ggplot(df, aes(main_group, value, fill = sub_group)) +
  stat_summary(fun = mean, geom = "col", colour = "grey25",
               position = position_dodge(.8), width = .7) +
  stat_summary(fun.data = mean_se, geom = "errorbar",
               position = position_dodge(.8), width = .18) +
  geom_signif(comparisons = list(c("A", "B")),
              map_signif_level = TRUE, tip_length = .01) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  labs(x = NULL, y = "均值 ± SE") +
  theme_classic()
