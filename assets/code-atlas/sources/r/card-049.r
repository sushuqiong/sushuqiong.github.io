library(circlize)
set.seed(49)
sectors <- c("通路A", "通路B", "通路C", "通路D")
flows <- matrix(sample(2:18, 16, TRUE), 4, 4,
                dimnames = list(sectors, sectors))
diag(flows) <- 0
chordDiagram(flows,
             grid.col = c("#3c6e9e", "#c4713f", "#4f8a80", "#c9a227"),
             directional = 1, direction.type = c("arrows", "diffHeight"),
             link.sort = TRUE, annotationTrack = "grid")
circos.clear()
