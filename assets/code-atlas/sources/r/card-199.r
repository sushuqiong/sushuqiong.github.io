library(magrittr)
library(ggplot2); library(dplyr)
cancers <- c("ACC","BLCA","BRCA","CESC","COAD","GBM","HNSC","KIRC",
             "KIRP","LIHC","LUAD","LUSC","OV","PRAD","STAD","THCA")
fc <- c(1.8, 1.2, -0.6, 2.1, 1.5, 0.4, 1.5, -1.9, -0.3, 1.1, 0.9, 1.6, -0.8, -1.2, 0.5, -0.2)
set.seed(551)
lol <- data.frame(Cancer = cancers, log2FC = fc,
                  P = c(.001, .01, .2, .001, .005, .3, .008, .001, .5, .02, .03, .002, .09, .04, .3, .6)) %>%
  mutate(sig = ifelse(P < .05, "P < 0.05", "ns"),
         dir = ifelse(log2FC > 0, "肿瘤中高表达", "肿瘤中低表达"),
         Cancer = factor(Cancer, levels = Cancer[order(log2FC)]))
ggplot(lol, aes(log2FC, Cancer)) +
  geom_vline(xintercept = 0, colour = "grey55") +
  geom_segment(aes(x = 0, xend = log2FC, yend = Cancer, colour = dir), linewidth = .9) +
  geom_point(aes(colour = dir, size = sig)) +
  scale_colour_manual(values = c("肿瘤中高表达" = "#c4713f", "肿瘤中低表达" = "#3c6e9e")) +
  scale_size_manual(values = c("P < 0.05" = 3.2, "ns" = 1.6)) +
  labs(x = "log2FC（Tumor vs Normal）", y = NULL, colour = NULL, size = NULL) +
  theme_classic() + theme(legend.position = "bottom")
