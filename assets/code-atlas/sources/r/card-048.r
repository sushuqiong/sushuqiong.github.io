library(ggplot2); library(ggalluvial); library(patchwork); library(dplyr)

plot_dat <- data.frame(
  Description = c(rep("细胞周期", 6), rep("免疫应答", 5), rep("氧化磷酸化", 4)),
  geneID = c("CDK1", "CCNB1", "MCM2", "TOP2A", "PLK1", "AURKA",
             "CD8A", "GZMB", "IFNG", "IL2", "PRF1",
             "NDUFA1", "COX5A", "ATP5F1", "SDHB"))

ord <- c("细胞周期", "免疫应答", "氧化磷酸化")
cnt <- data.frame(Description = ord,
                  Count     = c(6L, 5L, 4L),
                  GeneRatio = c(6, 5, 4) / 15,
                  p.adjust  = c(0.0012, 0.0086, 0.0231))

plot_dat$Description <- factor(plot_dat$Description, levels = ord)
plot_dat$geneID      <- factor(plot_dat$geneID, levels = plot_dat$geneID)

p_sankey <- ggplot(plot_dat, aes(axis1 = Description, axis2 = geneID, y = 1)) +
  geom_alluvium(aes(fill = Description), alpha = .45, width = .16) +
  geom_stratum(width = .16, fill = "grey97", colour = "grey60", linewidth = .3) +
  geom_text(stat = "stratum", aes(label = after_stat(stratum)), size = 2.2) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  scale_x_discrete(limits = c("通路", "基因"), expand = c(.02, .02)) +
  theme_void() + theme(legend.position = "none")

p_bubble <- ggplot(cnt, aes(GeneRatio, factor(Description, levels = rev(ord)))) +
  geom_segment(aes(x = 0, xend = GeneRatio,
                   yend = factor(Description, levels = rev(ord))),
               colour = "grey85", linewidth = .4) +
  geom_point(aes(size = Count, colour = p.adjust)) +
  scale_colour_gradient(low = "#c4713f", high = "#3c6e9e", name = "p.adjust") +
  scale_size(range = c(2.5, 7), name = "基因数") +
  scale_x_continuous(limits = c(0, .45), expand = c(0, 0)) +
  labs(x = "GeneRatio", y = NULL) +
  theme_classic(base_size = 11) +
  theme(legend.position = "right",
        legend.key.size = unit(9, "pt"),
        legend.title = element_text(size = 8),
        legend.text  = element_text(size = 7))

p_bubble + p_sankey + plot_layout(widths = c(1, 1.6))
