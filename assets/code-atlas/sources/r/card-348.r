# library(GEOquery)
# gse <- getGEO("GSE62254", GSEMatrix = TRUE)
# eset <- gse[[1]]                        # 有些系列有多个平台
# expr <- exprs(eset)                     # 表达矩阵
# meta <- pData(eset)                     # 样本信息
# feat <- fData(eset)                     # 探针/基因注释
# # 只要补充文件
# getGEOSuppFiles("GSE62254")
cat("GPL 平台注释不全时用 biomaRt 或 org.Hs.eg.db 补基因名\n")
