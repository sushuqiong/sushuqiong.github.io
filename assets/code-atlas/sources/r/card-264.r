library(e1071)
set.seed(24)
n <- 150
df <- data.frame(x1 = rnorm(n), x2 = rnorm(n))
df$y <- factor(ifelse(df$x1^2 + df$x2^2 > 1, "外", "内"))
fit <- svm(y ~ ., data = df, kernel = "radial", probability = TRUE,
           cost = 1, gamma = .5)
pred <- predict(fit, df, probability = TRUE)
table(真实 = df$y, 预测 = pred)
# 调参
tune_fit <- tune(svm, y ~ ., data = df, kernel = "radial",
                 ranges = list(cost = 10^(-2:2), gamma = 10^(-3:1)))
tune_fit$best.parameters
