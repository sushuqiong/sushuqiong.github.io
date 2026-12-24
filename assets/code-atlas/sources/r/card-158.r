library(ggplot2); library(treemapify)
tm <- data.frame(Pathway = c("Cell cycle", "Immunity", "Apoptosis", "Metabolism",
                             "EMT", "Angiogenesis", "DNA repair"),
                 N = c(38, 31, 24, 19, 14, 9, 6))
ggplot(tm, aes(area = N, fill = N, label = Pathway)) +
  geom_treemap(colour = "white", size = 2, start = "topleft") +
  geom_treemap_text(colour = "white", place = "centre", grow = FALSE, size = 10) +
  scale_fill_gradientn(colours = c("#9dbfd8", "#3c6e9e", "#1d3f5e")) +
  theme_void() + theme(legend.position = "none")
