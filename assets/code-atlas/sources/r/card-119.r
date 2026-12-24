library(magrittr)
library(ggplot2)
library(dplyr)
set.seed(21)
hex <- expand.grid(col = 0:8, row = 0:5) %>%
  mutate(x = col * .866 + (row %% 2) * .433, y = row * .78,
         Grp = sample(c("G1", "G2", "G3"), n(), TRUE),
         N = round(runif(n(), 8, 60)))
ggplot(hex, aes(x, y)) +
  geom_point(aes(size = N, fill = Grp), shape = 21, colour = "white", stroke = .8) +
  geom_text(aes(label = N), size = 2.4, colour = "white", fontface = "bold") +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  scale_size_area(max_size = 11) +
  scale_x_continuous(expand = expansion(add = .5)) +
  scale_y_continuous(expand = expansion(add = .5)) +
  labs(title = "蜂窝图（点大小=样本量）") +
  theme_void(base_size = 12) +
  theme(legend.position = "none", plot.title = element_text(hjust = .5))
