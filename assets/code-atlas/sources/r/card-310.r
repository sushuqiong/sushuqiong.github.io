library(magrittr)
# library(Seurat)
# tcell <- subset(seu, cell_type %in% c("CD4 T", "CD8 T", "Treg"))
# tcell <- NormalizeData(tcell) %>% FindVariableFeatures() %>%
#          ScaleData() %>% RunPCA() %>%
#          FindNeighbors(dims = 1:15) %>% FindClusters(resolution = 0.4) %>%
#          RunUMAP(dims = 1:15)
# DimPlot(tcell, label = TRUE)
# # CD8 T 内部再分
# FeaturePlot(tcell, features = c("GZMK", "CX3CR1", "HAVCR2", "LAYN"))
cat("亚群分析必须从头跑流程，不能沿用全数据的 PCA\n")
