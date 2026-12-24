library(dplyr)
set.seed(73)
answers <- c("非常不同意", "不同意", "一般", "同意", "非常同意")
df <- data.frame(Q1 = factor(sample(1:5, 300, TRUE), 1:5, answers),
                 Q2 = factor(sample(1:5, 300, TRUE), 1:5, answers))
# janitor 一行
# janitor::tabyl(df$Q1)
# 批量：每题一行汇总同意率
res <- lapply(df, function(x) {
  p <- prop.table(table(x))
  data.frame(同意率 = sum(p[4:5]), 中立率 = p[3], 反对率 = sum(p[1:2]))
})
bind_rows(res, .id = "题目")
