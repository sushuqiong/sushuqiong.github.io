library(ggplot2); library(dplyr)
set.seed(582)
cells <- c("B细胞 记忆", "CD8 T细胞", "CD4 T细胞 记忆", "Treg", "NK细胞 活化",
           "单核细胞", "巨噬细胞 M1", "巨噬细胞 M2", "树突状细胞 活化", "中性粒细胞")
n_s <- 40
mat <- sapply(seq_along(cells), function(j) rlnorm(n_s, log(1.5), .45))
colnames(mat) <- cells
gene <- scale(mat[, "巨噬细胞 M2"]) * .8 + rnorm(n_s, 0, .6)
gc <- sapply(cells, function(cl) cor(gene, mat[, cl], method = "spearman"))
gp <- sapply(cells, function(cl) cor.test(gene, mat[, cl], method = "spearman")$p.value)
lol <- data.frame(Cell = factor(cells, levels = cells[order(gc)]),
                  r = as.numeric(gc), P = as.numeric(gp),
                  sig = ifelse(gp < .05, "P<0.05", "ns"))
ggplot(lol, aes(r, Cell)) +
  geom_vline(xintercept = 0, colour = "grey60") +
  geom_segment(aes(x = 0, xend = r, yend = Cell, colour = r > 0), linewidth = .85) +
  geom_point(aes(colour = r > 0, size = sig)) +
  scale_colour_manual(values = c("TRUE" = "#c4713f", "FALSE" = "#3c6e9e"), guide = "none") +
  scale_size_manual(values = c("P<0.05" = 3, "ns" = 1.5), name = NULL) +
  labs(x = "Spearman r", y = NULL) +
  theme_classic()
