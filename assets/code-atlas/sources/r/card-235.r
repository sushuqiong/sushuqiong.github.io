library(magrittr)
library(dplyr)
x <- c(3, 1, 4, 1, 5, 9, 2)
cumsum(x)          # 累计和
cummax(x)          # 历史最大值
lag(x); lead(x)    # 向前/向后错位
x - lag(x)         # 一阶差分（环比变化）
# 应用：计算每位患者的就诊间隔
df <- data.frame(id = c(1, 1, 1, 2, 2), day = c(0, 30, 75, 0, 45))
df %>% group_by(id) %>% mutate(gap = day - lag(day))
