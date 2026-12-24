# RDS：通用
# saveRDS(seu, "seu.rds")
# seu <- readRDS("seu.rds")
# qs：更快更小（推荐大对象）
# library(qs)
# qsave(seu, "seu.qs")
# seu <- qread("seu.qs")
# # 多个对象打包
# save(list = c("df", "fit", "res"), file = "analysis.RData")
# load("analysis.RData")
cat("RData 会连变量名一起存；RDS 只存值，读入时自由命名，更推荐\n")
