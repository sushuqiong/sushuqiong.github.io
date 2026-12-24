library(ggplot2)
set.seed(83)
terms <- c("白细胞活化", "免疫应答", "细胞因子信号", "趋化因子通路",
           "氧化应激", "细胞黏附", "凋亡调控", "补体级联")
ego_df <- data.frame(
  Description = factor(terms, levels = rev(terms)),
  GeneRatio = runif(8, .08, .42),
  Count = sample(8:60, 8),
  p.adjust = runif(8, 1e-8, .05))
ggplot(ego_df, aes(GeneRatio, Description)) +
  geom_point(aes(size = Count, colour = -log10(p.adjust))) +
  scale_colour_gradient(low = "#9DBBFF", high = "#C53030") +
  scale_size(range = c(2.5, 8)) +
  labs(x = "GeneRatio", y = NULL, colour = "-log10(FDR)",
       title = "scGOEnrichment 结果（模拟）") +
  theme_classic()
