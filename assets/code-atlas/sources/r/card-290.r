library(timeROC); library(survival)
set.seed(41)
n <- 400
d <- data.frame(time = rexp(n, .04), status = rbinom(n, 1, .7),
                old = rnorm(n), new = rnorm(n))
d$new <- d$new * .5 + log(d$time + 1) * .3
tr_old <- timeROC(T = d$time, delta = d$status, marker = d$old,
                  cause = 1, times = c(12, 36, 60), iid = TRUE)
tr_new <- timeROC(T = d$time, delta = d$status, marker = d$new,
                  cause = 1, times = c(12, 36, 60), iid = TRUE)
data.frame(t = c(12, 36, 60), AUC_old = tr_old$AUC, AUC_new = tr_new$AUC)
# 显著性比较
compare(tr_old, tr_new, adjusted = TRUE)$p_values_AUC
