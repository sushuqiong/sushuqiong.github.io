set.seed(12)
n <- 200
d <- data.frame(x1 = rnorm(n), x2 = rnorm(n))
d$y <- 2 + 1.5 * d$x1 - .8 * d$x2 + rnorm(n)
fit <- lm(y ~ x1 + x2, data = d)
summary(fit)
confint(fit)                 # 系数 95% CI
par(mfrow = c(2, 2)); plot(fit)   # 残差/QQ/尺度-位置/杠杆
# 共线性
car::vif(fit)                # VIF > 10 有共线性问题
# 逐步回归（探索用）
step(fit, direction = "both", trace = 0)
