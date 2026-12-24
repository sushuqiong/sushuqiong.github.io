library(vip); library(randomForest)
set.seed(26)
n <- 300
df <- data.frame(matrix(rnorm(n * 10), n, 10))
colnames(df) <- paste0("G", 1:10)
df$y <- factor(rbinom(n, 1, plogis(df$G1 * 1.5 - df$G2)))
fit <- randomForest(y ~ ., data = df)
vip(fit, method = "permute", train = df, target = "y",
    metric = "accuracy", pred_wrapper = predict, nsim = 10)
