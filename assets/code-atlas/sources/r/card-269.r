library(glmnet); library(survival)
set.seed(29)
n <- 150; p <- 200
X <- matrix(rnorm(n * p), n, p, dimnames = list(NULL, paste0("G", 1:p)))
time <- rexp(n, rate = exp(-X[, 1] - X[, 2]))
status <- rbinom(n, 1, .8)
y <- Surv(time, status)
cv <- cv.glmnet(X, y, family = "cox", alpha = 1)
cf <- coef(cv, s = "lambda.min")
sel <- rownames(cf)[cf[, 1] != 0]
sel                                    # 入选基因
risk <- as.numeric(X[, sel] %*% cf[sel, 1])  # 风险评分
