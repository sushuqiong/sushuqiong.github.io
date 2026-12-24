library(magrittr)
library(ggplot2); library(dplyr)
set.seed(242)
genes <- c("CXCL8", "IL6", "STAT3", "MMP9", "VEGFA", "TNF", "JUN", "MYC")
pr <- expand.grid(Gene = genes, Pair = 1:6, Time = c("前", "后")) %>%
  mutate(Delta = rnorm(n(), ifelse(Time == "后", -.6, .6), .6)) %>%
  group_by(Gene) %>% mutate(Z = scale(Delta)[, 1]) %>% ungroup()
ggplot(pr, aes(interaction(Time, Pair), Gene, fill = Z)) +
  geom_tile(colour = "white", linewidth = .4) +
  scale_fill_gradient2(low = "#3c6e9e", mid = "white", high = "#c4713f",
                       midpoint = 0, name = "Z-score") +
  theme_minimal() + theme(axis.text.x = element_text(angle = 90, size = 6.5),
                          axis.title = element_blank(), panel.grid = element_blank())
