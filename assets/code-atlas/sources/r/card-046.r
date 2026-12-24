library(ComplexHeatmap)
alter_fun <- list(
  Missense = function(x, y, w, h) grid.rect(x, y, w*0.9, h*0.9, gp = gpar(fill = '#4C78A8', col = NA)),
  Truncating = function(x, y, w, h) grid.rect(x, y, w*0.9, h*0.9, gp = gpar(fill = '#E45756', col = NA)))
oncoPrint(mat, alter_fun = alter_fun,
          col = c('Missense' = '#4C78A8', 'Truncating' = '#E45756'),
          top_annotation = HeatmapAnnotation(Type = clinical$tumor_type))
