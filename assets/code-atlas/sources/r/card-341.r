library(data.table)
# dt <- fread("huge.csv")                 # 自动识别分隔符
# dt <- fread("huge.csv.gz")              # 直接读压缩
# dt <- fread("huge.csv", select = c("id", "value"))   # 只读指定列
# # 读入后立即设键，后续筛选飞快
# setkey(dt, id)
# dt[.(1001)]                             # 按键查询
# # 转回 data.frame/tibble
# df <- as_tibble(dt)
cat("fread 支持 csv/tsv/gz/zip；nThread 参数控制线程数\n")
