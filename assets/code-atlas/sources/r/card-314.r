# library(AUCell); library(Seurat)
# expr <- GetAssayData(seu, layer = "data")
# rankings <- AUCell_buildRankings(expr)
# gene_sets <- list(Proliferation = c("MKI67", "TOP2A", "PCNA"),
#                   Exhaustion = c("HAVCR2", "PDCD1", "LAG3", "TOX"))
# auc <- AUCell_calcAUC(gene_sets, rankings)
# seu$prolif <- as.numeric(getAUC(auc)["Proliferation", ])
# FeaturePlot(seu, features = "prolif")
cat("AUCell 不依赖均值比较，对 dropout 稳健\n")
