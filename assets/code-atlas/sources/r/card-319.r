library(magrittr)
# library(Seurat)
# st <- Load10X_Spatial("visium_out/")
# st <- SCTransform(st, assay = "Spatial")
# SpatialFeaturePlot(st, features = c("EPCAM", "PTPRC"))
# # 聚类结果映射回组织
# st <- RunPCA(st) %>% FindNeighbors(dims = 1:20) %>%
#      FindClusters() %>% RunUMAP(dims = 1:20)
# SpatialDimPlot(st, label = TRUE)
cat("SCTransform 是空间数据的推荐归一化\n")
