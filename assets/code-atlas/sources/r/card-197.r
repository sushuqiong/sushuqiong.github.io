library(ggplot2); library(dplyr)
set.seed(99)
n <- 60; p_gene <- 500
grp <- factor(rep(c("Ctrl", "Treat-A", "Treat-B"), each = n / 3))
sig <- matrix(0, n, p_gene)
sig[grp == "Treat-A", 1:60] <- 1.6
sig[grp == "Treat-B", 61:120] <- 1.6
X <- sig + matrix(rnorm(n * p_gene), n, p_gene)
set.seed(5)
d_tsne <- data.frame(V1 = Rtsne::Rtsne(X, dims = 2, perplexity = 15, verbose = FALSE)$Y[, 1],
                     V2 = Rtsne::Rtsne(X, dims = 2, perplexity = 15, verbose = FALSE)$Y[, 2],
                     Group = grp)
d_umap <- data.frame(V1 = umap::umap(X)$layout[, 1],
                     V2 = umap::umap(X)$layout[, 2], Group = grp)
plot_dr <- function(d, xl, yl) {
  ggplot(d, aes(V1, V2, colour = Group)) +
    stat_ellipse(level = .68, linetype = 2, show.legend = FALSE) +
    geom_point(size = 2.2, alpha = .9) +
    scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
    labs(x = xl, y = yl) + theme_classic() +
    theme(legend.position = "top", legend.title = element_blank())
}
library(patchwork)
plot_dr(d_tsne, "tSNE1", "tSNE2") | plot_dr(d_umap, "UMAP1", "UMAP2")
