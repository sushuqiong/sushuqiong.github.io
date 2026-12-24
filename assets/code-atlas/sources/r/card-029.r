library(broom)
fit <- coxph(Surv(time, status) ~ expr, data = df)
tidy(fit, exponentiate = TRUE, conf.int = TRUE)
