library(glmnet)
x <- as.matrix(df[, genes]); y <- Surv(df$time, df$status)
cv <- cv.glmnet(x, y, family = 'cox', nfolds = 10)
coef(cv, s = 'lambda.min')
