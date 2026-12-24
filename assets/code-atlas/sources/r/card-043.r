library(pheatmap)
set.seed(43)
expr_mat <- matrix(rnorm(30 * 12, 8, 1.6), 30, 12,
                   dimnames = list(paste0("Gene", 1:30), paste0("S", 1:12)))
expr_mat[1:8, 1:6] <- expr_mat[1:8, 1:6] + 1.6   # 制造一组高表达
sample_anno <- data.frame(Group = rep(c("对照", "处理"), each = 6),
                          row.names = colnames(expr_mat))
pheatmap(expr_mat, scale = "row",
         color = colorRampPalette(c("#3B6FB6", "white", "#C72D2E"))(100),
         annotation_col = sample_anno, show_colnames = FALSE,
         main = "表达热图（按行标准化）")
