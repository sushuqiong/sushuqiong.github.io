library(magrittr)
library(ggplot2); library(dplyr); library(tidyr)
cells <- c("B细胞 初始","B细胞 记忆","浆细胞","CD8 T细胞","CD4 T细胞 初始",
           "CD4 T细胞 记忆","Treg","NK细胞 静息","NK细胞 活化","单核细胞",
           "巨噬细胞 M0","巨噬细胞 M1","巨噬细胞 M2","树突状细胞 静息",
           "树突状细胞 活化","肥大细胞 静息","肥大细胞 活化","嗜酸性粒细胞",
           "中性粒细胞","γδ T细胞","滤泡辅助T细胞","B细胞 浆母")
set.seed(581)
n_s <- 40
grp <- rep(c("Normal", "Tumor"), each = n_s / 2)
base <- runif(22, .5, 3)
mat <- sapply(1:22, function(j) rlnorm(n_s, log(base[j]) + rep(c(0, .3), each = 20), .45))
cell_prop <- mat / rowSums(mat); colnames(cell_prop) <- cells
long <- as.data.frame(cell_prop) %>%
  mutate(Sample = paste0("S", sprintf("%02d", 1:n_s)), Group = grp) %>%
  pivot_longer(all_of(cells), names_to = "Cell", values_to = "Prop")
cell_pal <- colorRampPalette(c("#3c6e9e","#c4713f","#4f8a80","#8f959b","#7b6b9e",
                               "#c9a227","#9dbfd8","#e2b48f","#8fbcb3","#b25b4b"))(22)
ggplot(long, aes(Sample, Prop, fill = Cell)) +
  geom_col(width = .82, colour = NA) +
  facet_grid(~ Group, scales = "free_x", space = "free_x") +
  scale_fill_manual(values = cell_pal, name = NULL) +
  scale_y_continuous(expand = c(0, 0), labels = scales::percent) +
  labs(y = "相对比例") +
  theme_classic() + theme(axis.text.x = element_blank(), axis.ticks.x = element_blank(),
                          legend.text = element_text(size = 7.2))
