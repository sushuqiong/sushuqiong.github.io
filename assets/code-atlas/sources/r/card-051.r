library(ggplot2)
ggplot(iris, aes(Species, Sepal.Length)) +
  geom_boxplot(width = .55, outlier.shape = NA,
               fill = "white", colour = "black") +
  geom_jitter(aes(colour = Species), width = .16, alpha = .7, size = 1.4) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  labs(x = NULL, y = "Sepal Length") +
  theme_classic(base_size = 12) +
  theme(axis.line = element_line(linewidth = .7),
        axis.text = element_text(colour = "black"),
        legend.position = "none")
