library(pROC)
set.seed(34)
n <- 300
y <- rbinom(n, 1, .4)
m1 <- rnorm(n) + y * 1.0
m2 <- rnorm(n) + y * 1.3
r1 <- roc(y, m1, quiet = TRUE)
r2 <- roc(y, m2, quiet = TRUE)
auc(r1); auc(r2)
roc.test(r1, r2, method = "delong")      # 配对 DeLong
ci.auc(r2)                               # AUC 的 95% CI
