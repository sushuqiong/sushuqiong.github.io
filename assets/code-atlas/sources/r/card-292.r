library(rms)
set.seed(43)
n <- 300
d <- data.frame(x1 = rnorm(n), x2 = rnorm(n), x3 = rnorm(n))
d$y <- rbinom(n, 1, plogis(-1 + d$x1 + .8 * d$x2))
dd <- datadist(d); options(datadist = "dd")
fit <- lrm(y ~ x1 + x2 + x3, data = d, x = TRUE, y = TRUE)
v <- validate(fit, B = 200)              # 200 次 Bootstrap
v                                        # optimism 校正的 Dxy/C-index
# C-index = (Dxy + 1) / 2
(v["Dxy", "index.corrected"] + 1) / 2
