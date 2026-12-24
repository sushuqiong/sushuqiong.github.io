library(magrittr)
library(ggplot2); library(dplyr); library(tidyr)
set.seed(581)
cells <- c("CD8 T细胞", "Treg", "NK细胞 活化", "巨噬细胞 M2", "肥大细胞 活化", "中性粒细胞")
effect <- c(-1.4, 1.1, -0.9, 1.6, .8, .5)
n_s <- 40
grp <- rep(c("Normal", "Tumor"), each = n_s / 2)
mat <- sapply(seq_along(cells), function(j)
  rlnorm(n_s, log(1.5) + rep(c(0, effect[j]), each = 20), .45))
colnames(mat) <- cells
long <- as.data.frame(mat) %>% mutate(Group = grp) %>%
  pivot_longer(all_of(cells), names_to = "Cell", values_to = "Prop")
diff_stat <- long %>% group_by(Cell) %>%
  summarise(P = wilcox.test(Prop[Group == "Tumor"], Prop[Group == "Normal"])$p.value,
            y = max(Prop) * 1.05, .groups = "drop") %>%
  mutate(star = case_when(P < .001 ~ "***", P < .01 ~ "**", P < .05 ~ "*", TRUE ~ "ns"))
ggplot(long, aes(Cell, Prop, fill = Group)) +
  geom_boxplot(width = .6, outlier.size = .8, position = position_dodge(.7)) +
  geom_text(data = diff_stat, aes(Cell, y, label = star), inherit.aes = FALSE, size = 4.2) +
  scale_fill_manual(values = c("Normal" = "#8f959b", "Tumor" = "#c4713f"), name = NULL) +
  labs(y = "相对比例", x = NULL) +
  theme_classic() + theme(axis.text.x = element_text(angle = 30, hjust = 1),
                          legend.position = "top")
