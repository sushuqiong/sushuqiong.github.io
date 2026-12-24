# library(Seurat)
# seu <- CellCycleScoring(seu,
#   s.features = cc.genes$s.genes,
#   g2m.features = cc.genes$g2m.genes)
# DimPlot(seu, group.by = "Phase")       # 检查周期是否驱动聚类
# # 如果周期主导了分群，回归去除
# seu <- ScaleData(seu, vars.to.regress = c("S.Score", "G2M.Score"))
# # 折中：保留差异但单独建模
# seu$CC.Diff <- seu$S.Score - seu$G2M.Score
cat("是否回归去除有争议：增殖本身就是某些细胞类型的特征\n")
