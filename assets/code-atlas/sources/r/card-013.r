library(ggplot2); library(ggpubr)
set.seed(13)
data_long <- data.frame(
  group = rep(c("对照", "处理"), each = 20),
  value = c(rnorm(20, 10, 2), rnorm(20, 12.6, 2.3)))
t_res <- t.test(value ~ group, data = data_long)
ggplot(data_long, aes(group, value, fill = group)) +
  geom_boxplot(alpha = .7, width = .55, outlier.shape = NA) +
  geom_jitter(width = .1, alpha = .5, size = 1.8) +
  geom_signif(comparisons = list(c("对照", "处理")),
              map_signif_level = TRUE, tip_length = .01) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f")) +
  labs(subtitle = paste0("t 检验 p = ", format(t_res$p.value, digits = 3)),
       x = NULL, y = "表达量") +
  theme_classic() + theme(legend.position = "none")
