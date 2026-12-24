library(magrittr)
set.seed(240)
library(dplyr)
x <- c(3, 1, 4, 1, 5, 9, 2, 6)
min_rank(x)                  # 1 2 4 2 5 8 3 6（并列取最小名次）
min_rank(desc(x))            # 降序排名
ntile(x, 4)                  # 四分位分组 1-4
cut(x, breaks = c(0, 3, 6, 10), labels = c("低", "中", "高"))
# 应用：按表达量中位数分高低组
df <- data.frame(expr = rnorm(100, 6, 1.5))
df %>% mutate(grp = ifelse(expr > median(expr), "高表达", "低表达"))
