library(survival)
fit <- coxph(Surv(time, status) ~ expr + stage, data = df)
summary(fit)
