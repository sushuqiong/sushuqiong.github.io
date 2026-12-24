library(magrittr)
library(ggplot2); library(dplyr); library(ggridges)
set.seed(7)
pw <- data.frame(
  Pathway = c("HALLMARK_E2F_TARGETS", "HALLMARK_G2M_CHECKPOINT",
              "HALLMARK_HYPOXIA", "HALLMARK_TNFA_SIGNALING",
              "HALLMARK_INTERFERON_GAMMA", "HALLMARK_APOPTOSIS",
              "HALLMARK_FATTY_ACID_METABOLISM", "HALLMARK_OXIDATIVE_PHOSPHORYLATION"),
  NES = c(2.31, 2.05, 1.72, 1.58, 1.44, -1.36, -1.81, -2.12))
genes <- pw %>% rowwise() %>%
  reframe(Pathway = Pathway, NES = NES,
          rank01 = if (NES > 0) rbeta(180, 1.2, 6) else rbeta(180, 6, 1.2)) %>%
  ungroup() %>% mutate(Pathway = factor(Pathway, levels = rev(pw$Pathway)))
ggplot(genes, aes(rank01, Pathway, fill = NES)) +
  geom_density_ridges_gradient(scale = 1.15, rel_min_height = .01,
                               colour = "white", linewidth = .4) +
  geom_vline(xintercept = c(0, 1), linetype = 3, colour = "grey60") +
  scale_fill_gradient2(low = "#3c6e9e", mid = "grey88", high = "#c4713f",
                       midpoint = 0, name = "NES") +
  scale_x_continuous(breaks = c(0, .5, 1), labels = c("高表达端", "中间", "低表达端")) +
  labs(x = "基因排序位置", y = NULL) +
  theme_classic()
