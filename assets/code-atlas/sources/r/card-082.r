library(magrittr)
library(ggplot2); library(dplyr)
set.seed(82)
n <- 1500
markers <- data.frame(gene = paste0("G", 1:n),
                      avg_log2FC = rnorm(n, 0, .55),
                      p_val_adj = runif(n)^3)
markers <- markers %>%
  mutate(neglog10p = -log10(p_val_adj),
         sig = case_when(p_val_adj < .05 & avg_log2FC > .25 ~ "上调",
                         p_val_adj < .05 & avg_log2FC < -.25 ~ "下调",
                         TRUE ~ "不显著"))
ggplot(markers, aes(avg_log2FC, neglog10p, colour = sig)) +
  geom_point(size = 1.2, alpha = .7) +
  geom_vline(xintercept = c(-.25, .25), linetype = "dashed", colour = "grey60") +
  geom_hline(yintercept = -log10(.05), linetype = "dashed", colour = "grey60") +
  scale_colour_manual(values = c("上调" = "#c4713f", "下调" = "#3c6e9e",
                                 "不显著" = "grey70")) +
  labs(x = "avg log2FC (cluster 0 vs 1)", y = "-log10(校正 P)", colour = NULL) +
  theme_classic()
