library(magrittr)
library(ggplot2); library(dplyr); library(tidyr); library(tibble)
set.seed(581)
cells <- c("CD8 T细胞", "Treg", "NK细胞 活化", "巨噬细胞 M2",
           "单核细胞", "中性粒细胞", "浆细胞", "树突状细胞 活化")
n_s <- 40
mat <- sapply(seq_along(cells), function(j) rlnorm(n_s, log(1.5), .45))
colnames(mat) <- cells
mat[, "Treg"] <- mat[, "Treg"] + mat[, "CD8 T细胞"] * .8   # 制造相关
cc <- cor(mat, method = "spearman")
hc <- hclust(as.dist(1 - cc))
ord_c <- hc$labels[hc$order]
hm <- as.data.frame(cc) %>%
  tibble::rownames_to_column("C1") %>%
  pivot_longer(-C1, names_to = "C2", values_to = "r") %>%
  mutate(C1 = factor(C1, levels = ord_c), C2 = factor(C2, levels = ord_c))
ggplot(hm, aes(C1, C2, fill = r)) +
  geom_tile(colour = "white", linewidth = .3) +
  scale_fill_gradient2(low = "#3c6e9e", mid = "white", high = "#c4713f",
                       midpoint = 0, limits = c(-1, 1), name = "r") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1),
        panel.grid = element_blank(), axis.title = element_blank())
