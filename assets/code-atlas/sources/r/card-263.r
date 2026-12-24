library(xgboost)
set.seed(23)
n <- 500
X <- matrix(rnorm(n * 15), n, 15)
y <- rbinom(n, 1, plogis(X[, 1] * 2 - X[, 2]))
dtrain <- xgb.DMatrix(X[1:400, ], label = y[1:400])
dtest <- xgb.DMatrix(X[401:500, ], label = y[401:500])
fit <- xgb.train(params = list(objective = "binary:logistic", max_depth = 4,
                               eta = .1),
                 data = dtrain, nrounds = 100,
                 watchlist = list(train = dtrain, test = dtest),
                 early_stopping_rounds = 10, verbose = 0)
pred <- predict(fit, dtest)
xgb.importance(colnames(X), model = fit)
