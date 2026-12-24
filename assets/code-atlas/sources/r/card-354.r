library(dplyr)
files <- paste0("f", 1:50, ".csv")
# 慢：反复 rbind
# res <- data.frame()
# for (f in files) res <- rbind(res, read.csv(f))
# 快：列表 + 一次合并
# lst <- lapply(files, read.csv)
# res <- bind_rows(lst)
# 更快：purrr 一行
# res <- map_dfr(files, read.csv, .id = "src")
# 1000 个文件时 data.table
# res <- rbindlist(lapply(files, data.table::fread), idcol = "src")
cat("文件列名不完全一致时 bind_rows 自动补 NA，rbind 直接报错\n")
