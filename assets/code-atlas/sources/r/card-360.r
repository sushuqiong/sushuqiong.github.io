library(magrittr)
library(dplyr)
set.seed(75)
df <- data.frame(matrix(sample(c(1:5, NA), 200 * 10, TRUE,
                               prob = c(rep(.19, 5), .05)), 200, 10))
names(df) <- paste0("Q", 1:10)
# 每人缺失率
df$na_rate <- rowSums(is.na(df)) / 10
# 缺失 > 30% 的问卷剔除
df_clean <- df %>% filter(rowSums(is.na(.)) / 10 <= .3)
# 每题缺失率
colMeans(is.na(df_clean))
# 简单插补：该题中位数
df_clean <- df_clean %>%
  mutate(across(everything(),
                ~ ifelse(is.na(.), median(., na.rm = TRUE), .)))
