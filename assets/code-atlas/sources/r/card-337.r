library(purrr)
safe_read <- safely(read.csv)
files <- c("a.csv", "不存在.csv", "b.csv")
res <- map(files, safe_read)
ok <- map_lgl(res, ~ is.null(.x$error))
res[ok]                    # 成功的结果
files[!ok]                 # 失败的文件清单
# possibly：失败时返回默认值
safe_mean <- possibly(mean, otherwise = NA_real_)
map_dbl(list(1:3, "abc", 4:6), safe_mean)   # 2, NA, 5
