library(circlize)
edges <- data.frame(
  from = c(rep("CD4 T", 3), rep("CD8 T", 3), rep("B cell", 2)),
  to   = c("Cytokine", "Cell cycle", "Apoptosis", "Cytotoxicity",
           "Exhaustion", "Apoptosis", "BCR signaling", "Apoptosis"),
  w    = c(18, 12, 7, 15, 9, 5, 11, 6))
mat <- as.matrix(xtabs(w ~ from + to, data = edges))
ord <- c("CD4 T", "CD8 T", "B cell", "Cytokine", "Cell cycle",
         "Apoptosis", "Cytotoxicity", "Exhaustion", "BCR signaling")
col_fun <- c("CD4 T" = "#3c6e9e", "CD8 T" = "#c4713f", "B cell" = "#4f8a80",
             "Cytokine" = "#9dbfd8", "Cell cycle" = "#e2b48f", "Apoptosis" = "#8fbcb3",
             "Cytotoxicity" = "#9aa7b1", "Exhaustion" = "#7b6b9e", "BCR signaling" = "#c9a227")
circos.clear()
circos.par(gap.after = c(rep(3, 3), 10, rep(3, 4), 10), start.degree = 90)
chordDiagram(mat, grid.col = col_fun, transparency = .45, order = ord,
             annotationTrack = "grid", link.border = NA, scale = TRUE)
circos.track(track.index = 1, panel.fun = function(x, y) {
  circos.text(CELL_META$xcenter, CELL_META$ylim[1] + mm_y(3),
              CELL_META$sector.index, facing = "clockwise", niceFacing = TRUE,
              adj = c(0, .5), cex = .62)
}, bg.border = NA)
title("细胞类型与通路的关联强度")
circos.clear()
