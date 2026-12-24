library(magrittr)
library(tidyr); library(dplyr)
# 每个患者的多次随访记录存在列表列里
df <- tibble(id = 1:2,
             visits = list(data.frame(day = c(0, 30), crp = c(12, 5)),
                           data.frame(day = c(0, 45, 90), crp = c(20, 15, 8))))
df %>% unnest(visits)
# 反向：把多行打包成列表列
df %>% unnest(visits) %>% group_by(id) %>%
  nest(data = c(day, crp))
