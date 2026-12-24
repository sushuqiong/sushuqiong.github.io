library(caret)
set.seed(31)
n <- 300
df <- data.frame(matrix(rnorm(n * 10), n, 10))
colnames(df) <- paste0("V", 1:10)
df$y <- factor(rbinom(n, 1, plogis(df$V1 - df$V2)))
fit <- train(y ~ ., data = df, method = "rf",
             trControl = trainControl(method = "cv", number = 5),
             tuneLength = 3)
fit$bestTune
predict(fit, df)
# 换模型只改 method: "glmnet" "xgbTree" "svmRadial" "knn" ...
