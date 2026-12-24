library(magrittr)
library(ggplot2)
library(dplyr)
set.seed(22)
dm <- expand.grid(Row = LETTERS[1:6], Col = paste0("S", 1:10)) %>%
  mutate(V = round(runif(n(), 0, 12), 1))
ggplot(dm, aes(Col, Row)) +
  geom_point(aes(colour = V, size = V)) +
  scale_colour_gradientn(colours = c("#e8f0f6", "#9dbfd8", "#3c6e9e")) +
  scale_size_continuous(range = c(1.5, 7)) +
  labs(title = "点阵图（大小+颜色映射）") +
  theme_void(base_size = 12) +
  theme(axis.text = element_text(size = 9, colour = "grey25"),
        axis.title = element_blank(),
        legend.position = "right", legend.title = element_blank())
