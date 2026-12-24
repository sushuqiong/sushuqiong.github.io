library(rpart)
set.seed(35)
n <- 300
d <- data.frame(age = rnorm(n, 60, 10), marker = rnorm(n),
                stage = factor(sample(c("I", "II", "III"), n, TRUE)))
d$y <- factor(rbinom(n, 1, plogis(-2 + .04 * d$age + d$marker)),
              labels = c("无事件", "事件"))
fit <- rpart(y ~ age + marker + stage, data = d, cp = .01)
plot(fit, uniform = TRUE, margin = .08, main = "决策树（rpart）")
text(fit, use.n = TRUE, all = TRUE, cex = .8, col = "#244a68")
