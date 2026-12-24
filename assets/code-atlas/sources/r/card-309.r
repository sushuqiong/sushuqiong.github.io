# library(Seurat)
# FeaturePlot(seu, features = c("EPCAM", "MKI67"),
#             cols = c("grey90", "#c4713f"), ncol = 2)
# # 多基因多簇比较
# DotPlot(seu, features = c("CD3D", "CD8A", "MS4A1", "CD14",
#                           "EPCAM", "COL1A1")) +
#   scale_colour_gradient2(low = "#3c6e9e", mid = "white", high = "#c4713f") +
#   theme(axis.text.x = element_text(angle = 45, hjust = 1))
# VlnPlot(seu, features = "EPCAM", pt.size = 0)   # 小提琴图
cat("DotPlot 点大小=表达细胞比例，颜色=平均表达\n")
