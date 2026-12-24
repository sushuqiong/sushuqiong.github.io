library(magrittr)
library(ggplot2)
library(dplyr)
set.seed(51)
df <- expand.grid(Month = 1:12, Cell = c("CD4 T", "CD8 T", "B cell", "NK", "Mono")) %>%
  mutate(Prop = c(outer(rep(1, 12), c(32, 24, 18, 14, 12)) *
                    matrix(rep(1 + rnorm(60, 0, .12), 1), 12, 5)))
df <- df %>% group_by(Month) %>% mutate(Prop = Prop / sum(Prop)) %>% ungroup()
ggplot(df, aes(Month, Prop, fill = Cell)) +
  geom_area(colour = "white", linewidth = .2) +
  scale_fill_manual(values = c("#3c6e9e", "#4f8a80", "#c4713f", "#8f959b", "#7b6b9e")) +
  scale_x_continuous(breaks = seq(1, 12, 2)) +
  coord_polar(theta = "x", start = -pi / 12) +
  labs(title = "极坐标面积图（玫瑰环）") +
  theme_classic(base_size = 12) +
  theme(axis.text = element_blank(), axis.ticks = element_blank(),
        axis.title = element_blank(), axis.line = element_blank(),
        legend.position = "right", legend.title = element_blank(),
        panel.grid.major.y = element_line(colour = "grey88", linewidth = .3))
