library(magrittr)
set.seed(335)
big <- matrix(rnorm(1e7), 1000, 10000)   # 约 80MB
object.size(big) %>% format(units = "MB")
rm(big)
gc()                       # 强制垃圾回收
gc()                       # 连续两次更彻底
# 查看当前环境所有对象大小
sapply(ls(), function(x) format(object.size(get(x)), units = "MB"))
# 超大矩阵用 data.table 或磁盘格式
# bigmemory / ff / arrow
