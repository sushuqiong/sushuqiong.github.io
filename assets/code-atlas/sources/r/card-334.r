library(progress)
pb <- progress_bar$new(total = 100,
  format = "[:bar] :percent 剩余:eta")
for (i in 1:100) {
  Sys.sleep(.05)       # 模拟耗时操作
  pb$tick()
}
# 日志：sink 把输出写进文件
# sink("run.log", split = TRUE)   # split=TRUE 屏幕也显示
# cat("开始分析", as.character(Sys.time()), "\n")
# # ... 分析代码 ...
# sink()
