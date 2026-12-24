library(magrittr)
library(ggplot2); library(dplyr)
set.seed(42)
terms_bp <- c("细胞外基质组织", "胶原纤维组织", "细胞趋化", "白细胞迁移",
              "T细胞活化", "血管生成调控", "细胞粘附正调控", "炎症反应",
              "细胞周期G2/M转换", "DNA复制")
terms_kegg <- c("ECM-受体相互作用", "PI3K-Akt信号通路", "细胞因子-受体相互作用",
                "粘着斑", "TNF信号通路", "细胞周期", "p53信号通路", "IL-17信号通路")
d <- data.frame(
  Term = c(terms_bp, terms_kegg),
  Category = rep(c("GO-BP", "KEGG"), c(10, 8)),
  Count = c(sample(20:120, 10), sample(10:80, 8)),
  GeneRatio = round(runif(18, 0.04, 0.22), 3),
  padj = 10^(-sort(runif(18, 2, 18)))) %>%
  mutate(neglogP = -log10(padj),
         Term = factor(Term, levels = Term[order(Category, GeneRatio)]))
ggplot(d, aes(GeneRatio, Term)) +
  geom_point(aes(size = Count, fill = neglogP), shape = 21, colour = "grey25", alpha = .9) +
  scale_fill_gradient(low = "#7fb3d8", high = "#c4713f", name = expression(-log[10](P[adj]))) +
  scale_size_continuous(range = c(2.5, 9), name = "基因数") +
  facet_grid(rows = vars(Category), scales = "free_y", space = "free_y") +
  labs(x = "GeneRatio", y = NULL) +
  theme_classic() + theme(strip.text.y = element_text(face = "bold"))
