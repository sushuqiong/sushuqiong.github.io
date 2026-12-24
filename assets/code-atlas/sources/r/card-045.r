library(ComplexHeatmap); library(circlize)
set.seed(45)
score_mat <- matrix(runif(20 * 8, 0, 100), 20, 8,
                    dimnames = list(paste0("Gene", 1:20), paste0("S", 1:8)))
Heatmap3D(score_mat, name = "score",
          col = colorRamp2(c(0, 50, 100), c("#2166AC", "#F7F7F7", "#B2182B")),
          row_names_side = "left")
