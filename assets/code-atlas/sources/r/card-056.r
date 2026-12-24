library(ggplot2)
set.seed(56)
df <- data.frame(
  item = paste0("通路", 1:12),
  value = sample(20:90, 12),
  group = rep(c("A", "B"), 6))
ggplot(df, aes(reorder(item, value), value, fill = group)) +
  geom_col(width = .82) +
  coord_polar(theta = "y") +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f")) +
  ylim(-30, 95) +
  theme_void()
