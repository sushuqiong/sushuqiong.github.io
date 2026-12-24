library(magrittr)
library(ggplot2); library(dplyr)
set.seed(60)
df <- expand.grid(Sample = paste0("S", 1:12),
                  Cell = c("T", "B", "Myeloid", "Epithelial", "Stromal")) %>%
  mutate(Group = rep(c("Tumor", "Normal"), each = 30),
         N = round(runif(n(), 50, 800))) %>%
  group_by(Sample) %>% mutate(Prop = N / sum(N)) %>% ungroup()
ggplot(df, aes(Sample, Prop, fill = Cell)) +
  geom_col(width = .8, colour = NA) +
  facet_grid(~ Group, scales = "free_x", space = "free_x") +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80", "#c9a227", "#7b6b9e")) +
  scale_y_continuous(labels = scales::percent, expand = c(0, 0)) +
  theme_classic() + theme(axis.text.x = element_blank(), legend.title = element_blank())
