library(magrittr)
library(tidyr); library(dplyr)
df <- data.frame(id = c(1, 1, 2, 2, 2),
                 key = c("a", "a", "a", "b", "b"),
                 val = c(10, 12, 20, 22, 24))
# 方法 1：先汇总重复键
df %>% group_by(id, key) %>% summarise(val = mean(val), .groups = "drop") %>%
  pivot_wider(names_from = key, values_from = val)
# 方法 2：values_fn 指定聚合函数
df %>% pivot_wider(names_from = key, values_from = val, values_fn = mean)
