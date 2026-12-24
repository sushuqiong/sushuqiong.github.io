library(pheatmap)
set.seed(38)
mat <- matrix(rnorm(200), 20, 10,
              dimnames = list(paste0("G", 1:20), paste0("S", 1:10)))
mat[1:8, 1:5] <- mat[1:8, 1:5] + 2
ann <- data.frame(Group = rep(c("A", "B"), each = 5), row.names = colnames(mat))
pheatmap(mat,
         color = colorRampPalette(c("#3c6e9e", "white", "#c4713f"))(100),
         annotation_col = ann,
         show_colnames = FALSE,
         fontsize_row = 7,
         cluster_rows = TRUE, cluster_cols = TRUE)
