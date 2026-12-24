library(ggplot2)
br <- data.frame(Group = rep(c("A 型", "B 型", "C 型"), c(6, 9, 4)),
                 idx = c(1:6, 1:9, 1:4))
ggplot(br, aes(idx, Group, fill = Group)) +
  geom_tile(width = .92, height = .55, colour = "white", linewidth = 1) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  labs(x = "病例块（1 块 = 10 例）", y = NULL) +
  theme_void() + theme(axis.text = element_text(size = 9, colour = "grey30"),
                       legend.position = "none")
