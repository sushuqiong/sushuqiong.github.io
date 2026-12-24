library(ggplot2); library(ggsci)
set.seed(57)
df <- data.frame(group = rep(c("对照", "低剂量", "高剂量"), each = 40))
df$expr <- c(rnorm(40, 8, 1.5), rnorm(40, 10, 1.8), rnorm(40, 13, 2))
ggplot(df, aes(group, expr, fill = group)) +
  geom_boxplot(width = .55, outlier.shape = NA, alpha = .9) +
  geom_jitter(width = .12, size = 1.1, alpha = .5) +
  scale_fill_npg() +
  labs(x = NULL, y = "表达量") +
  theme_classic() + theme(legend.position = "none")
