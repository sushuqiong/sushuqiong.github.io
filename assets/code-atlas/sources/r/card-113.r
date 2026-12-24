library(ggplot2)
df <- data.frame(Pathway = paste0("通路", 1:10),
                 NES = c(2.4, 1.9, 1.6, 1.3, .9, .7, .5, .3, .2, .1))
df$id <- as.numeric(factor(df$Pathway, levels = df$Pathway))
ggplot(df, aes(id, NES, fill = NES)) +
  geom_col(width = .85, colour = "white", linewidth = .2) +
  coord_polar(start = -pi / 2) +
  scale_fill_gradientn(colours = c("#dbe6f0", "#3c6e9e")) +
  scale_x_continuous(breaks = 1:10, labels = df$Pathway) +
  labs(title = "极坐标柱状图") +
  theme_minimal(base_size = 11) +
  theme(axis.title = element_blank(), axis.text.y = element_blank(),
        axis.text.x = element_text(size = 7.5, colour = "grey20"),
        legend.position = "none")
