library(timeROC)
roc <- timeROC(T = df$time, delta = df$status,
               marker = df$expr, cause = 1,
               times = c(365, 1095, 1825))
roc$AUC
