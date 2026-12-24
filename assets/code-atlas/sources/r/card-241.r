library(magrittr)
set.seed(241)
library(dplyr)
df <- data.frame(g = rep(c("A", "B"), 10), v = rnorm(20))
# magrittr 管道
df %>% group_by(g) %>% summarise(m = mean(v))
# 原生管道（R >= 4.1）
df |> group_by(g) |> summarise(m = mean(v))
# 原生管道占位符是 _（且只能用一次、须具名）
# df |> lm(v ~ g, data = _)  # R 4.2+ 支持
# %>% 的占位符是 .
df %>% lm(v ~ g, data = .)
