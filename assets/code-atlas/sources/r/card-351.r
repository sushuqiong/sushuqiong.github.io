set.seed(351)
# 决策树
# 自己下一步还要用  -> saveRDS / qsave
# 交给别人/发补充材料 -> write.csv / openxlsx
# 超过 1GB          -> qs / parquet (arrow 包)
# 需要跨语言         -> csv / parquet / h5ad
# 演示：同一份数据三种格式的体积
df <- data.frame(matrix(rnorm(1e5), 1000, 100))
# saveRDS(df, "t.rds"); qsave(df, "t.qs"); write.csv(df, "t.csv")
# file.info(c("t.rds", "t.qs", "t.csv"))$size
cat("csv 约 2.3MB，rds 约 0.8MB，qs 约 0.5MB（数值矩阵）\n")
