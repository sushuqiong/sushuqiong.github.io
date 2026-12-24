library(magrittr)
library(dplyr)
set.seed(72)
n <- 200
df <- data.frame(id = 1:n)
for (i in 1:8) df[[paste0("Q", i)]] <- sample(1:5, n, TRUE)
# Q3、Q5 是反向题：6 - x 翻转
df <- df %>% mutate(Q3r = 6 - Q3, Q5r = 6 - Q5)
# 维度均分（例：1-4 题维度 A，5-8 维度 B）
df <- df %>% mutate(
  dimA = rowMeans(across(c(Q1, Q2, Q3r, Q4)), na.rm = TRUE),
  dimB = rowMeans(across(c(Q5r, Q6, Q7, Q8)), na.rm = TRUE),
  total = rowMeans(across(c(Q1, Q2, Q3r, Q4, Q5r, Q6, Q7, Q8)), na.rm = TRUE))
head(df[, c("id", "dimA", "dimB", "total")])
