library(ggplot2); library(dplyr)
set.seed(99)
n <- 60; p_gene <- 500
grp <- factor(rep(c("Ctrl", "Treat-A", "Treat-B"), each = n / 3))
sig <- matrix(0, n, p_gene)
sig[grp == "Treat-A", 1:60] <- 1.6
sig[grp == "Treat-B", 61:120] <- 1.6
X <- sig + matrix(rnorm(n * p_gene), n, p_gene)
pca <- prcomp(X, scale. = TRUE)
ve <- round(100 * pca$sdev^2 / sum(pca$sdev^2), 1)
d_pca <- data.frame(PC1 = pca$x[, 1], PC2 = pca$x[, 2], Group = grp)
ggplot(d_pca, aes(PC1, PC2, colour = Group)) +
  stat_ellipse(level = .68, linewidth = .5, linetype = 2, show.legend = FALSE) +
  geom_point(size = 2.2, alpha = .9) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  labs(x = sprintf("PC1 (%.1f%%)", ve[1]), y = sprintf("PC2 (%.1f%%)", ve[2])) +
  theme_classic() + theme(legend.position = "top", legend.title = element_blank())
