library(magrittr)
library(dplyr); library(tidyr)
x <- c(1, NA, 3, NA, 5)
is.na(x); sum(is.na(x))                 # 缺失个数
mean(x); mean(x, na.rm = TRUE)          # 不加 na.rm 得 NA
df <- data.frame(id = 1:4, a = c(1, NA, 3, NA), b = c(NA, 2, 3, 4))
df %>% replace_na(list(a = 0, b = 99))  # 按列填不同值
df %>% drop_na(a)                       # 只删 a 缺失的行
df %>% fill(a, .direction = "down")     # 用上一个非缺失值填充
