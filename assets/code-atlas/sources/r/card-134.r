library(ggplot2)
set.seed(91)
v <- rnorm(180, 10, 2)
ggplot(data.frame(v), aes(sample = v)) +
  stat_qq(size = 1.6, colour = "#3c6e9e", alpha = .8) +
  stat_qq_line(colour = "#c4713f", linewidth = .6, linetype = "22") +
  labs(title = "QQ 图（正态性检验）", x = "理论分位数", y = "样本分位数") +
  theme_classic(base_size = 12)
