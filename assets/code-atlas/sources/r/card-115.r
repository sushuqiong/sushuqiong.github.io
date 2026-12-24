library(magrittr)
library(ggplot2)
library(dplyr)
df3 <- expand.grid(Cell = c("CD4 T", "CD8 T", "B cell"), Sub = c("Naive", "Memory", "Effector")) %>%
  mutate(Prop = c(.42, .31, .22, .28, .38, .34, .30, .31, .44))
df3$Cell <- factor(df3$Cell, levels = c("CD4 T", "CD8 T", "B cell"))
ggplot(df3, aes(Cell, Prop, fill = Sub)) +
  geom_col(position = position_dodge(.85), width = .78, colour = "white", linewidth = .25) +
  coord_polar() +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  labs(title = "分组放射柱状图") +
  theme_minimal(base_size = 11) +
  theme(axis.title = element_blank(), axis.text.y = element_blank(),
        axis.text.x = element_text(size = 9, colour = "grey20"),
        legend.position = "right", legend.title = element_blank())
