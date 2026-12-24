library(pROC)
roc_obj <- roc(df$status, df$score)
coords(roc_obj, 'best', best.method = 'youden')
