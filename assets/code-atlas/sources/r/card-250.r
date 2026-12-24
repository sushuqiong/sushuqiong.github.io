set.seed(6)
x <- rnorm(50, 10, 2)
shapiro.test(x)              # P > 0.05 不能拒绝正态
ks.test(x, "pnorm", 10, 2)   # KS 检验
# 实践建议
# n < 50: Shapiro + QQ 图
# n >= 50: 直接看直方图/QQ 图，检验太敏感
library(ggplot2)
ggplot(data.frame(x = x), aes(sample = x)) +
  stat_qq() + stat_qq_line(colour = "#c4713f") +
  theme_classic()
