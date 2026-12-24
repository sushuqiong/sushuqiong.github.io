library(caret)
set.seed(123)
idx <- createDataPartition(df$status, p = 0.7, list = FALSE)
train <- df[idx, ]; valid <- df[-idx, ]
