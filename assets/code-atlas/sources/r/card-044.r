library(ComplexHeatmap); library(circlize)
set.seed(44)
n_g <- 24; n_s <- 12
expr_mat <- matrix(rnorm(n_g * n_s, 6, 1.4), n_g, n_s,
                   dimnames = list(paste0("Gene", 1:n_g), paste0("S", 1:n_s)))
gene_anno <- data.frame(
  Pathway = rep(c("炎症", "代谢", "增殖"), each = 8),
  row.names = rownames(expr_mat))
sample_anno <- data.frame(Group = rep(c("对照", "处理"), each = 6),
                          row.names = colnames(expr_mat))
Heatmap(t(scale(t(expr_mat))), name = "Z-score",
        left_annotation = rowAnnotation(Pathway = gene_anno$Pathway),
        top_annotation = HeatmapAnnotation(Group = sample_anno$Group),
        col = colorRamp2(c(-2, 0, 2), c("#3B6FB6", "white", "#C72D2E")),
        show_column_names = FALSE, column_title = "通路注释热图")
