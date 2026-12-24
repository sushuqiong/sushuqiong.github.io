# library(TCGAbiolinks)
# q <- GDCquery(project = "TCGA-LIHC",
#               data.category = "Transcriptome Profiling",
#               data.type = "Gene Expression Quantification",
#               workflow.type = "STAR - Counts")
# GDCdownload(q)
# expr <- GDCprepare(q)
# # 提取 counts 矩阵与样本信息
# counts <- assay(expr)
# meta <- colData(expr)
# # 临床数据
# clin <- GDCquery_clinic("TCGA-LIHC", "clinical")
cat("GDCprepare 自动合并样本并带注释；下载慢可分段重来，断点续传\n")
