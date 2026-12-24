set.seed(3)
df <- data.frame(g = factor(rep(c("A", "B", "C"), each = 25)),
                 y = c(rnorm(25, 10), rnorm(25, 11), rnorm(25, 12.5)))
fit <- aov(y ~ g, data = df)
summary(fit)                  # 总体 F 检验
TukeyHSD(fit)                 # 两两比较 + 校正 P 值
# 提取成数据框画图用
tk <- as.data.frame(TukeyHSD(fit)$g)
tk$pair <- rownames(tk)
# 公式接口的另一写法
oneway.test(y ~ g, data = df, var.equal = FALSE)  # 方差不齐时
