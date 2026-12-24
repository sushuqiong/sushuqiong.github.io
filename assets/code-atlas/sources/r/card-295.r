library(MatchIt)
set.seed(46)
n <- 500
d <- data.frame(age = rnorm(n, 60, 10), stage = sample(1:3, n, TRUE))
d$treat <- rbinom(n, 1, plogis(-1 + .05 * d$age + .5 * (d$stage == 3)))
d$y <- 10 - 3 * d$treat + .05 * d$age + rnorm(n)
m <- matchit(treat ~ age + stage, data = d, method = "nearest", ratio = 1)
summary(m)                               # 匹配前后 SMD
plot(m, type = "density")                # 均衡性图
md <- match.data(m)
t.test(y ~ treat, data = md)             # 匹配后比较
