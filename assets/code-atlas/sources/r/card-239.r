set.seed(239)
library(dplyr)
df <- data.frame(id = 1:100, age = rnorm(100, 60, 10),
                 sex = sample(c("M", "F"), 100, TRUE),
                 crp = abs(rnorm(100, 15, 10)))
str(df)              # 结构：行列数、类型、前几值
glimpse(df)          # dplyr 版，横排更好看
summary(df)          # 数值列五数概括
skimr::skim(df)      # 增强版：缺失率、直方图文字版
# 数值列被读成字符？多半混入了文本
# df$age <- as.numeric(df$age) 会 NA 警告 -> 先找异常值
# df$age[!grepl("^\\d+\\.?$|^\\d+\\.\\d+$", df$age)]
