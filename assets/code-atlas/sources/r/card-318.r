# library(Seurat)
# features <- list(Exhaustion = c("HAVCR2", "PDCD1", "LAG3", "TOX", "TIGIT"))
# seu <- AddModuleScore(seu, features = features, name = "ExhScore")
# colnames(seu@meta.data)[grep("ExhScore", colnames(seu@meta.data))]
# FeaturePlot(seu, features = "ExhScore1")
# VlnPlot(seu, features = "ExhScore1", group.by = "cell_type")
cat("Ctrl 参数默认 100 个背景基因；基因集小于 5 个时评分不稳\n")
