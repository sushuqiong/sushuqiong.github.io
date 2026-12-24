library(rms)
set.seed(32)
n <- 400
d <- data.frame(x1 = rnorm(n), x2 = rnorm(n))
d$y <- rbinom(n, 1, plogis(-1 + d$x1 - .5 * d$x2))
dd <- datadist(d); options(datadist = "dd")
fit <- lrm(y ~ x1 + x2, data = d, x = TRUE, y = TRUE)
cal <- calibrate(fit, method = "boot", B = 200)
plot(cal, xlab = "预测概率", ylab = "实际比例")
