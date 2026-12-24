library(dplyr)
library(Seurat)
library(magrittr)
markers <- FindAllMarkers(seu, only.pos = TRUE,
                          min.pct = 0.25, logfc.threshold = 0.25)
markers %>% group_by(cluster) %>% slice_max(avg_log2FC, n = 5)
