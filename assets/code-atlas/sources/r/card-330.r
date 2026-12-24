# 批量读取并汇总
files <- list.files("counts/", pattern = "\\.txt$", full.names = TRUE)
res <- data.frame()
for (f in files) {
  d <- read.delim(f)
  d$sample <- basename(f)                # 记录来源
  res <- rbind(res, d)
}
# 进度与容错
for (i in seq_along(files)) {
  cat(sprintf("[%d/%d] %s\n", i, length(files), basename(files[i])))
  tryCatch({
    # 处理代码
  }, error = function(e) message("失败: ", files[i], " -> ", e$message))
}
