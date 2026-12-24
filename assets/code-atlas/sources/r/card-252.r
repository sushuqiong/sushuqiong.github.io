set.seed(8)
a <- rnorm(200, 10, 5); b <- rnorm(200, 10.5, 5)
t.test(a, b)$p.value                    # 可能不显著
# Cohen's d = 均值差 / 合并标准差
d_eff <- (mean(a) - mean(b)) / sqrt((sd(a)^2 + sd(b)^2) / 2)
abs(d_eff)                              # 0.2 小 / 0.5 中 / 0.8 大
# rstatix 直接算
# rstatix::cohens_d(a, b)
# 率的比较报 OR
tab <- matrix(c(40, 60, 25, 75), 2)
fisher.test(tab)$estimate
