library(ggplot2)
my_theme <- theme_classic(base_size = 12) +
  theme(axis.text = element_text(colour = "grey15"),
        axis.line = element_line(linewidth = .45, colour = "grey25"),
        plot.title = element_text(face = "bold", size = 13, hjust = .5),
        plot.subtitle = element_text(size = 9.5, colour = "grey40", hjust = .5),
        legend.position = "top", legend.title = element_blank(),
        legend.key.size = unit(.8, "lines"),
        plot.margin = margin(12, 14, 8, 10))
df <- data.frame(x = rnorm(50), y = rnorm(50))
ggplot(df, aes(x, y)) + geom_point(colour = "#3c6e9e") + my_theme
