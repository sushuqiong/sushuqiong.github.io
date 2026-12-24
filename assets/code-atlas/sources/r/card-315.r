# library(Seurat); options(Seurat.object.assay.version = "v5")
# seu <- CreateSeuratObject(counts_list)   # v5 自动分 layer
# Layers(seu)                              # 查看数据层
# # 整合前合并 counts
# seu <- JoinLayers(seu)
# # 或保持分层做整合
# seu <- IntegrateLayers(seu, method = HarmonyIntegration,
#                        orig.reduction = "pca", new.reduction = "harmony")
cat("v5 的 BPCells 磁盘存储可处理百万级细胞\n")
