library(randomForestSRC)
fit <- rfsrc(Surv(time, status) ~ ., data = df,
             ntree = 1000, nodesize = 5, importance = TRUE)
vimp <- sort(fit$importance, decreasing = TRUE)
