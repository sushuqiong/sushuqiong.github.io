library(rms)
dd <- datadist(data); options(datadist = 'dd')
fit <- Glm(y ~ rcs(exposure, 4) + age + sex,
           data = data, family = quasibinomial(),
           weights = weights, x = TRUE, y = TRUE)
anova(fit)  # 看 Nonlinear 行的 P 值
