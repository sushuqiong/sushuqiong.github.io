library(survC1)
set.seed(42)
n <- 400
d <- data.frame(time = rexp(n, .04), status = rbinom(n, 1, .7),
                old = rnorm(n), new = rnorm(n))
d$new <- d$new * .5 + log(d$time + 1) * .35
t0 <- 36
out <- with(d, IDI.INF(time, status, cbind(old), cbind(old, new), t0))
# out$m1 = IDI, out$m2 = 连续 NRI, out$m3 = 中位改善
out$m1; out$m2
# 也可用 nricens 包：
# nricens::nricens(mdl.std = fit_old, mdl.new = fit_new, t0 = 36)
