set.seed(13)
# 连续：配对 t（差值近似正态）
pre <- rnorm(30, 15, 3); post <- pre - rnorm(30, 2, 1.5)
t.test(pre, post, paired = TRUE)
# 连续但偏态：Wilcoxon 符号秩
wilcox.test(pre, post, paired = TRUE)
# 分类配对（治疗前后阳性率）：McNemar
tab <- matrix(c(12, 8, 3, 27), 2,
              dimnames = list(治疗前 = c("阳", "阴"), 治疗后 = c("阳", "阴")))
mcnemar.test(tab)
