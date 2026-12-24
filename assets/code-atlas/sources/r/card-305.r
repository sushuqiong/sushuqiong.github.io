library(magrittr)
# library(harmony); library(Seurat)
# seu <- NormalizeData(seu) %>% FindVariableFeatures() %>% ScaleData() %>% RunPCA()
# seu <- RunHarmony(seu, group.by.vars = "orig.ident")
# seu <- FindNeighbors(seu, reduction = "harmony", dims = 1:20)
# seu <- FindClusters(seu, resolution = 0.5)
# seu <- RunUMAP(seu, reduction = "harmony", dims = 1:20)
# DimPlot(seu, group.by = "orig.ident")   # 检查批次混合效果
cat("整合后下游 reduction 都要换成 harmony\n")
