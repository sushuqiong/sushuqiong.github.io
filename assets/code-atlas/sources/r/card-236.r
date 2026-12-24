library(magrittr)
set.seed(42)                  # 种子相同结果相同
sample(1:100, 10)               # 无放回抽 10 个
sample(c("A", "B"), 10, TRUE, prob = c(.7, .3))  # 有放回+加权
rnorm(5, mean = 100, sd = 15)   # 正态
rbinom(5, 10, .3)               # 二项
runif(5, 0, 1)                  # 均匀
rexp(5, .1)                     # 指数（生存时间常用）
# 分层抽样：每组抽 5 个
library(dplyr)
df <- data.frame(g = rep(LETTERS[1:3], 10), v = rnorm(30))
df %>% group_by(g) %>% slice_sample(n = 5)
