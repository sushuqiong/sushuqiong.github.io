library(ggplot2)
set.seed(31)
df <- data.frame(value = c(rnorm(220, 8, 1.6), rnorm(180, 11, 2.2)),
                 Group = rep(c("正常", "疾病"), c(220, 180)))
ggplot(df, aes(value, fill = Group)) +
  geom_histogram(position = "identity", bins = 32, alpha = .55, colour = "white", linewidth = .2) +
  geom_density(aes(y = after_stat(count) * 2.6, colour = Group), linewidth = .7, fill = NA) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f")) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f")) +
  labs(title = "频数分布图 + 核密度", x = "指标值", y = "频数") +
  theme_classic(base_size = 12) +
  theme(legend.position = "top", legend.title = element_blank())
