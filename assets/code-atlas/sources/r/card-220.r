library(magrittr)
library(dplyr)
df <- data.frame(id = 1:5,
                 a = c(1.2, 3.4, NA, 2.1, 4.0),
                 b = c(10, 20, 30, NA, 50),
                 c = c(5, 3, 8, 6, 2))
df %>% summarise(across(a:c, list(mean = \(x) mean(x, na.rm = TRUE),
                                  sd   = \(v) sd(v, na.rm = TRUE))))
# 批量标准化（z-score）
df %>% mutate(across(a:c, \(v) as.numeric(scale(v))))
# 按类型选列：只对数值列取对数
df %>% mutate(across(where(is.numeric), \(v) log1p(v)))
