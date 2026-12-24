library(cmprsk)
set.seed(45)
n <- 400
d <- data.frame(time = rexp(n, .04),
                event = sample(0:2, n, TRUE, prob = c(.4, .35, .25)),  # 0删失 1目标 2竞争
                x = rnorm(n))
# 累积发生函数
cif <- cuminc(d$time, d$event)
plot(cif[[1]]$time, cif[[1]]$est, type = "s",
     xlab = "时间", ylab = "累积发生率")
# Fine-Gray 回归
cov <- model.matrix(~ x, data = d)[, -1, drop = FALSE]
fg <- crr(d$time, d$event, cov)
summary(fg)
