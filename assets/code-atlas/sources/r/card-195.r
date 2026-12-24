library(magrittr)
library(ggplot2); library(dplyr); library(ggdendro)
set.seed(17)
mk <- function(n, shift) matrix(rnorm(n * 6, mean = shift), n, 6,
                                dimnames = list(NULL, paste0("M", 1:6)))
expr <- rbind(mk(8, 2.2), mk(8, 0), mk(8, -2.2))
rownames(expr) <- paste0("S", sprintf("%02d", 1:24))
expr <- expr + matrix(rnorm(24 * 6, 0, .8), 24, 6)
hc <- hclust(dist(expr), method = "ward.D2")
cl <- cutree(hc, k = 3)
dd <- dendro_data(hc, type = "rectangle")
leaf_lab <- dd$labels %>%
  mutate(Cluster = factor(paste0("Cluster ", cl[as.character(label)])))
ggplot(dd$segments) +
  geom_segment(aes(x = x, y = y, xend = xend, yend = yend),
               colour = "grey45", linewidth = .55) +
  geom_point(data = leaf_lab, aes(x = x, y = 0, colour = Cluster), size = 3.2) +
  geom_text(data = leaf_lab, aes(x = x, y = -0.25, label = label, colour = Cluster),
            angle = 60, hjust = 1, size = 3.4) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  scale_y_continuous(expand = expansion(mult = c(.28, .06))) +
  labs(y = "聚类高度") +
  theme_classic() + theme(axis.text.x = element_blank(), axis.line.x = element_blank(),
                          axis.ticks.x = element_blank(), legend.position = "top")
