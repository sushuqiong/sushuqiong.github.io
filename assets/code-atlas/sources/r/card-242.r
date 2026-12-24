library(dplyr)
df <- data.frame(x = c(1, 2, NA, 4), g = c("a", "b", "c", "d"))
filter(df, x > 1)                 # NA 的行被丢弃！
filter(df, x > 1 | is.na(x))      # 想保留 NA 要显式写
filter(df, g %in% c("a", "c"))    # 多值匹配用 %in%
filter(df, between(x, 1, 3))      # 闭区间 [1,3]
filter(df, nchar(g) == 1)         # 任意条件都能写
