# library(Seurat); library(SingleCellExperiment)
# # Seurat -> SCE
# sce <- as.SingleCellExperiment(seu)
# # SCE -> Seurat
# seu2 <- as.Seurat(sce, counts = "counts", data = "logcounts")
# # 带上降维结果
# seu2[["umap"]] <- CreateDimReducObject(
#   embeddings = reducedDim(sce, "UMAP"), key = "UMAP_")
cat("转完后检查 dimreduc 是否跟过来；层名 counts/logcounts 要对上\n")
