library(survival)
set.seed(9)
n <- 200
d <- data.frame(time = rexp(n, rep(c(.02, .04), each = n / 2)),
                status = rbinom(n, 1, .7),
                grp = rep(c("低危", "高危"), each = n / 2))
survdiff(Surv(time, status) ~ grp, data = d)
# 提取 P 值
sd_fit <- survdiff(Surv(time, status) ~ grp, data = d)
p <- 1 - pchisq(sd_fit$chisq, length(sd_fit$n) - 1)
p
