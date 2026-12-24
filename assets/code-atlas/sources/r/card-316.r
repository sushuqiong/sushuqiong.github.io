# library(scDblFinder); library(SingleCellExperiment)
# sce <- SingleCellExperiment(list(counts = counts))
# sce <- scDblFinder(sce, samples = sce$batch)
# table(sce$scDblFinder.class)           # singlet / doublet
# sce <- sce[, sce$scDblFinder.class == "singlet"]
# # 转回 Seurat
# seu <- CreateSeuratObject(counts(sce))
cat("双胞率约 0.8%/1000 细胞；10X 上样量越大双胞越多\n")
