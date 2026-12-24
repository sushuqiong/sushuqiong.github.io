set.seed(331)
library(parallel)
cl <- makeCluster(detectCores() - 1)     # 留一个核给系统
# 导出需要的对象到各核
clusterExport(cl, c("my_data", "my_func"))
res <- parLapply(cl, 1:100, function(i) {
  # 每个核独立执行
  mean(rnorm(1000))
})
stopCluster(cl)                          # 用完必须关
# future 方案（更现代）
# library(future.apply)
# plan(multisession, workers = 4)
# res <- future_lapply(1:100, function(i) mean(rnorm(1000)))
