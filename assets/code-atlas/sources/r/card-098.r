library(ggplot2)
df <- data.frame(
  category = c("细菌", "真菌", "病毒", "古菌", "未分类"),
  count = c(420, 180, 60, 25, 95))
df$prop <- df$count / sum(df$count)
ggplot(df, aes(x = "", y = count, fill = category)) +
  geom_col(width = 1, colour = "white") +
  coord_polar(theta = "y") +
  geom_text(aes(label = sprintf("%s\n%.1f%%", category, prop * 100)),
            position = position_stack(vjust = .5), size = 3) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80",
                               "#c9a227", "#8f959b")) +
  theme_void() + theme(legend.position = "none")
