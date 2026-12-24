# library(SingleR); library(celldex); library(Seurat)
# ref <- celldex::HumanPrimaryCellAtlasData()
# sce <- as.SingleCellExperiment(seu)
# pred <- SingleR(test = sce, ref = ref, labels = ref$label.main)
# seu$cell_type <- pred$labels
# table(pred$labels)
# # 人工复核经典 marker
# FeaturePlot(seu, features = c("EPCAM", "PTPRC", "COL1A1"))
cat("SingleR 初筛 + marker 复核是注释的标准组合\n")
