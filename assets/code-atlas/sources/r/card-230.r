library(magrittr)
library(dplyr)
x <- c(-2, 0, 3, 7, 12)
ifelse(x > 0, "正", "非正")
case_when(
  x < 0            ~ "负",
  x == 0           ~ "零",
  x <= 5           ~ "小",
  x <= 10          ~ "中",
  TRUE             ~ "大")     # TRUE 兜底，相当于 else
# 在 mutate 里生成分组变量
df <- data.frame(age = c(25, 45, 61, 70))
df %>% mutate(grp = case_when(age < 40 ~ "青年", age < 60 ~ "中年", TRUE ~ "老年"))
