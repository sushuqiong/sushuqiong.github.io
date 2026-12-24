library(ggplot2)
set.seed(47)
terms <- c("细胞周期", "DNA 复制", "免疫应答", "氧化磷酸化",
           "p53 通路", "EMT", "血管生成", "凋亡")
gsea_df <- data.frame(
  term = factor(terms, levels = rev(terms)),
  gene_ratio = runif(8, .1, .5),
  core_gene_count = sample(20:120, 8),
  NES = rnorm(8, 0, 1.2))
ggplot(gsea_df, aes(gene_ratio, term)) +
  geom_point(aes(size = core_gene_count, color = NES),
             shape = 21, stroke = 1, fill = "white") +
  scale_color_gradient2(low = "#2B6CB0", mid = "#F8FAFC", high = "#C53030",
                        midpoint = 0) +
  scale_size(range = c(3, 9)) +
  labs(x = "GeneRatio", y = NULL, size = "核心基因数") +
  theme_classic()
