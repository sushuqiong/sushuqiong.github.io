library(glmnet)
set.seed(28)
n <- 200; p <- 100
X <- matrix(rnorm(n * p), n, p)
y <- rbinom(n, 1, plogis(X[, 1:5] %*% rep(1, 5)))
# alpha = 1 LASSO, 0 岭回归, 0.5 弹性网络
cv <- cv.glmnet(X, y, family = "binomial", alpha = .5)
coef(cv, s = "lambda.1se")                 # 稀疏解
# 比较不同 alpha
sapply(c(0, .25, .5, .75, 1), function(a) {
  cvf <- cv.glmnet(X, y, family = "binomial", alpha = a)
  min(cvf$cvm)
})
