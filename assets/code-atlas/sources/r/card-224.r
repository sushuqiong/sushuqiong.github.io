library(magrittr)
library(dplyr)
a <- data.frame(id = c(1, 2, 2), x = 1:3)
b <- data.frame(id = c(2, 2, 3), y = 4:6)
# 检查键是否唯一
a %>% count(id) %>% filter(n > 1)
b %>% count(id) %>% filter(n > 1)
# 2 在两边都重复 -> 笛卡尔积, 结果 2x2=4 行
left_join(a, b, by = "id")
# 正确做法: 先各自去重或汇总
left_join(distinct(a, id, .keep_all = TRUE),
          distinct(b, id, .keep_all = TRUE), by = "id")
