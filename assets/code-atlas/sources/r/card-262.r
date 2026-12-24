library(randomForest)
set.seed(22)
n <- 300
df <- data.frame(matrix(rnorm(n * 20), n, 20))
colnames(df) <- paste0("G", 1:20)
df$y <- factor(rbinom(n, 1, plogis(df$G1 * 1.5 - df$G2 + df$G3 * .5)))
fit <- randomForest(y ~ ., data = df, ntree = 500, importance = TRUE)
fit                      # OOB 误差
importance(fit)          # MeanDecreaseGini
varImpPlot(fit)          # 重要性图
pred <- predict(fit, df) # 预测
