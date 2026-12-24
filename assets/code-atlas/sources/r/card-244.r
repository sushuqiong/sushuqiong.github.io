set.seed(1)
a <- rnorm(30, 10, 2); b <- rnorm(30, 11, 2)
t.test(a, b)                     # 独立样本（默认 Welch 校正）
t.test(a, b, var.equal = TRUE)   # 经典 Student 版（要求方差齐）
pre <- rnorm(20, 15, 3); post <- pre - rnorm(20, 2, 1)
t.test(pre, post, paired = TRUE) # 配对（治疗前后）
t.test(a, mu = 10)               # 单样本 vs 已知值
# 结果提取
r <- t.test(a, b)
r$p.value; r$conf.int; r$estimate
