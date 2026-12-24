# library(org.Hs.eg.db)
# ids <- c("ENSG00000141510", "ENSG00000121858")
# # clusterProfiler 的 bitr
# clusterProfiler::bitr(ids, fromType = "ENSEMBL",
#                       toType = c("SYMBOL", "ENTREZID"),
#                       OrgDb = org.Hs.eg.db)
# # 注意一对多：先聚合或去重
# # AnnotationDbi 原生写法
# AnnotationDbi::select(org.Hs.eg.db, keys = ids,
#                       columns = c("SYMBOL", "ENTREZID"), keytype = "ENSEMBL")
cat("ENSEMBL 版本号（.11）要去掉：sub('\\\\..*', '', ids)\n")
