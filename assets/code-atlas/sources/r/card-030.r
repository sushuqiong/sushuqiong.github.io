library(survival)
fit <- coxph(Surv(time, status) ~ expr, data = df)
cox.zph(fit)
