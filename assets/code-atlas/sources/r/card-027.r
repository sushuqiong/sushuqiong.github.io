library(survival)
sd <- survdiff(Surv(time, status) ~ group, data = df)
p <- 1 - pchisq(sd$chisq, df = 1)
