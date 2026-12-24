library(Seurat)
library(magrittr)
seu <- NormalizeData(seu) %>% FindVariableFeatures() %>%
  ScaleData() %>% RunPCA() %>%
  FindNeighbors(dims = 1:20) %>% FindClusters(resolution = 0.5) %>%
  RunUMAP(dims = 1:20)
DimPlot(seu, reduction = 'umap')
