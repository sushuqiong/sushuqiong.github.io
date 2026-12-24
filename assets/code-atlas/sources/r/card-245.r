library(magrittr)
set.seed(2)
a <- rexp(30, .1); b <- rexp(30, .12)
wilcox.test(a, b)                        # 独立样本 Mann-Whitney U
wilcox.test(a, b, paired = TRUE)         # 配对 Wilcoxon 符号秩
wilcox.test(a, b, exact = FALSE, correct = FALSE)  # 大样本关校正
# 效应量：r = Z / sqrt(N)
r <- wilcox.test(a, b)
qnorm(r$p.value / 2)                     # 近似 Z（符号视方向）
# 批量比较
library(dplyr)
df <- data.frame(g = rep(c("A", "B"), each = 30),
                 x1 = rexp(60, .1), x2 = rexp(60, .2))
df %>% summarise(p1 = wilcox.test(x1[g == "A"], x1[g == "B"])$p.value,
                 p2 = wilcox.test(x2[g == "A"], x2[g == "B"])$p.value)
