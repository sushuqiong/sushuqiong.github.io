library(DALEX); library(randomForest)
set.seed(30)
n <- 300
df <- data.frame(matrix(rnorm(n * 8), n, 8))
colnames(df) <- paste0("G", 1:8)
df$y <- factor(rbinom(n, 1, plogis(df$G1 * 2 - df$G3)))
fit <- randomForest(y ~ ., data = df)
exp1 <- explain(fit, data = df[, 1:8], y = as.numeric(df$y) - 1)
mp <- model_parts(exp1, B = 10)          # 变量重要性
plot(mp)
pp <- predict_parts(exp1, df[1, 1:8])    # 单个样本的 SHAP 分解
plot(pp)
