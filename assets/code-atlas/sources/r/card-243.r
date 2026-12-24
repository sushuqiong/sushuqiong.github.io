library(dplyr)
a <- data.frame(id = 1:2, x = c("a", "b"))
b <- data.frame(id = 3:4, x = c("c", "d"), y = c(9, 9))
bind_rows(a, b)          # 列不同自动补 NA（rbind 会报错）
bind_rows(a, b, .id = "src")   # 加来源标记列
c1 <- data.frame(z = c("p", "q", "r", "s"))
bind_cols(a, c1)         # 按位置拼列，行数必须一致
