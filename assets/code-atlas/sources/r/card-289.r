library(survival)
set.seed(40)
n <- 300
d <- data.frame(time = rexp(n, .03), status = rbinom(n, 1, .7),
                age = rnorm(n, 60, 10), marker1 = rnorm(n), marker2 = rnorm(n))
# 1 单因素筛选
uni <- sapply(c("age", "marker1", "marker2"), function(v) {
  summary(coxph(Surv(time, status) ~ d[[v]], data = d))$coefficients[1, "Pr(>|z|)"]
})
sel <- names(uni)[uni < .1]
# 2 多因素建模
fit <- coxph(as.formula(paste("Surv(time, status) ~", paste(sel, collapse = "+"))),
             data = d)
summary(fit)
# 3 风险评分分组
d$risk <- predict(fit, type = "risk")
d$grp <- ifelse(d$risk > median(d$risk), "高危", "低危")
survdiff(Surv(time, status) ~ grp, data = d)   # 4 验证分组有效性
