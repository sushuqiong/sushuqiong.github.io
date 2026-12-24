library(survival)
set.seed(10)
n <- 300
d <- data.frame(time = rexp(n, .03), status = rbinom(n, 1, .7),
                age = rnorm(n, 60, 10),
                stage = factor(sample(c("I", "II", "III"), n, TRUE)),
                expr = rnorm(n))
fit <- coxph(Surv(time, status) ~ age + stage + expr, data = d)
summary(fit)                    # HR = exp(coef)
# 比例风险假定检验
cox.zph(fit)                    # P > 0.05 满足假定
# 批量单因素 Cox
genes <- c("G1", "G2")
d$G1 <- rnorm(n); d$G2 <- rnorm(n)
sapply(genes, function(g) {
  f <- coxph(Surv(time, status) ~ d[[g]], data = d)
  c(HR = exp(coef(f)), P = summary(f)$coefficients[1, "Pr(>|z|)"])
})
