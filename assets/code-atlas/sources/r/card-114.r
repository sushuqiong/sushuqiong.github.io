library(ggplot2)
set.seed(8)
mk <- data.frame(Cell = rep(c("CD4 T", "CD8 T", "B cell", "NK"), each = 4),
                 Sub = rep(c("Naive", "Memory", "Effector", "Exhausted"), 4),
                 Prop = as.numeric(rmultinom(1, 400, rep(.25, 16))))
mk$Prop <- ave(mk$Prop, mk$Cell, FUN = function(x) x / sum(x))
ggplot(mk, aes(x = Cell, y = Prop, fill = Sub)) +
  geom_col(width = .8, colour = "white", linewidth = .3) +
  coord_polar() +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80", "#8f959b")) +
  labs(title = "环形堆叠条带图") +
  theme_minimal(base_size = 11) +
  theme(axis.title = element_blank(), axis.text.y = element_blank(),
        axis.text.x = element_text(size = 9, colour = "grey20"),
        legend.position = "right", legend.title = element_blank())
