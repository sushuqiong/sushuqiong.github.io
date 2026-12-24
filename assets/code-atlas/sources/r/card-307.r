library(magrittr)
# library(Seurat)
# markers <- FindAllMarkers(seu, only.pos = TRUE,
#                           min.pct = 0.25, logfc.threshold = 0.25)
# library(dplyr)
# top5 <- markers %>% group_by(cluster) %>% slice_max(avg_log2FC, n = 5)
# DoHeatmap(seu, features = top5$gene)          # 热图验证
# # 两组间差异（如某簇的 肿瘤 vs 正常）
# deg <- FindMarkers(seu, ident.1 = "3", group.by = "orig.type",
#                    subset.ident = "3")
cat("only.pos = TRUE 只要上调基因；avg_log2FC 排序取 top\n")
