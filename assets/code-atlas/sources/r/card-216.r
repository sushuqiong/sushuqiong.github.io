library(anndataR)
# h5ad -> Seurat 并保存 rds
obj <- read_h5ad("obj.h5ad", as = "Seurat")
saveRDS(obj, "obj_from_h5ad.rds")
# 或者先读成 AnnData 内存对象，再按需互转
adata <- read_h5ad("obj.h5ad")        # 默认 InMemoryAnnData
seu2 <- adata$as_Seurat()
sce  <- adata$as_SingleCellExperiment()
