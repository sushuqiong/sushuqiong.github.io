# 安装：请参考 smorabit/hdWGCNA 官方文档
# library(hdWGCNA); library(Seurat)
# seu <- SetupForWGCNA(seu, gene_select = "fraction",
#                      fraction = .05, wgcna_name = "tutorial")
# seu <- MetacellsByGroups(seu, group.by = c("cell_type", "orig.ident"),
#                          k = 25, max_shared = 10)
# seu <- NormalizeMetacells(seu)
# seu <- SetDatExpr(seu, group_name = "CD8 T", group.by = "cell_type")
# seu <- TestSoftPowers(seu)
# seu <- ConstructNetwork(seu, soft_power = 8)
# seu <- ModuleEigengenes(seu)
cat("hdWGCNA 流程见注释；核心是先在细胞类型内聚 metacell 再建网\n")
