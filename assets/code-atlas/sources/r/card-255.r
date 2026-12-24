set.seed(11)
n <- 400
d <- data.frame(age = rnorm(n, 60, 10),
                smoke = rbinom(n, 1, .4),
                marker = rnorm(n))
d$y <- rbinom(n, 1, plogis(-3 + .03 * d$age + .8 * d$smoke + .5 * d$marker))
fit <- glm(y ~ age + smoke + marker, data = d, family = binomial)
summary(fit)
# 系数转 OR 及 95% CI
or <- data.frame(OR = exp(coef(fit)),
                 exp(confint(fit)))
round(or, 3)
# 预测概率
d$pred <- predict(fit, type = "response")
