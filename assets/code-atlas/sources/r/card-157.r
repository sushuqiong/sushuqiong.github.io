library(magrittr)
library(ggplot2); library(dplyr)
w <- data.frame(Type = c("CR", "PR", "SD", "PD"), pct = c(17, 41, 27, 15))
cells <- data.frame(id = 1:100) %>%
  mutate(Type = rep(w$Type, times = round(w$pct)),
         row = ceiling(id / 10), col = ((id - 1) %% 10) + 1)
ggplot(cells, aes(col, -row, fill = Type)) +
  geom_tile(colour = "white", linewidth = 1.4) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80", "#c9a227")) +
  coord_equal() + theme_void() +
  theme(legend.position = "bottom", legend.title = element_blank())
