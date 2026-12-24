library(magrittr)
library(ggplot2); library(dplyr)
set.seed(222)
hm <- expand.grid(id = paste0("P", sprintf("%02d", 1:14)), t = seq(2, 30, 2)) %>%
  mutate(v = sin(t / 5 + as.numeric(factor(id)) / 3) + rnorm(n(), 0, .35),
         v = (v - min(v)) / (max(v) - min(v)))
ggplot(hm, aes(t, id, fill = v)) +
  geom_tile(height = .72) +
  scale_fill_gradientn(colours = c("#cfe0ec", "#9dbfd8", "#3c6e9e", "#1d3f5e"),
                       name = "标准化\n指标") +
  labs(x = "时间 (月)", y = NULL) +
  theme_classic() + theme(axis.text.y = element_text(size = 8))
