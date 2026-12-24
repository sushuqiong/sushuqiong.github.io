library(caret)
set.seed(25)
truth <- factor(rbinom(300, 1, .4), levels = 0:1, labels = c("阴", "阳"))
score <- rnorm(300) + as.numeric(truth == "阳") * 1.2
pred <- factor(ifelse(score > .5, "阳", "阴"), levels = c("阴", "阳"))
cm <- confusionMatrix(pred, truth, positive = "阳")
cm$overall["Accuracy"]; cm$byClass[c("Sensitivity", "Specificity")]
cm$table   # 原始 2x2 表
