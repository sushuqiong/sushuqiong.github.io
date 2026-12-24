library(magrittr)
library(ggplot2); library(dplyr)
set.seed(42)
d <- data.frame(
  Term = c("细胞外基质组织", "胶原纤维组织", "细胞趋化", "白细胞迁移", "T细胞活化",
           "血管生成调控", "细胞粘附正调控", "炎症反应", "细胞周期G2/M转换", "DNA复制"),
  Category = "GO-BP",
  Count = sample(20:120, 10),
  padj = 10^(-sort(runif(10, 2, 18)))) %>%
  mutate(neglogP = -log10(padj)) %>%
  slice_max(neglogP, n = 10) %>%
  mutate(Term = factor(Term, levels = Term[order(neglogP)]))
ggplot(d, aes(neglogP, Term)) +
  geom_col(width = .68, fill = "#3c6e9e", alpha = .92) +
  geom_text(aes(label = Count), hjust = -0.18, size = 3.1, colour = "grey30") +
  scale_x_continuous(expand = expansion(mult = c(0, .2))) +
  labs(x = expression(-log[10](P[adj])), y = NULL) +
  theme_classic()
