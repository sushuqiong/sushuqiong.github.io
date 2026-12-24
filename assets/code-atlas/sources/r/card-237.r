library(magrittr)
library(dplyr)
df <- data.frame(id = c(1, 1, 2, 2, 3), t = c(1, 2, 1, 2, 1), v = 11:15)
distinct(df)                          # 整行完全相同才去重
distinct(df, id)                      # 按 id 去重（只留 id 列）
distinct(df, id, .keep_all = TRUE)    # 按 id 去重且保留全部列
df[!duplicated(df$id), ]              # 基础 R 等价写法
# 保留每组最新一条（先按时间排再去重）
df %>% arrange(id, desc(t)) %>% distinct(id, .keep_all = TRUE)
