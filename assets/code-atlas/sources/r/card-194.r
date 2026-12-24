library(magrittr)
library(ggplot2); library(dplyr)
chr_len <- c(249, 243, 198, 191, 181, 171, 159, 146, 141, 136, 135, 134,
             115, 107, 102, 90, 83, 80, 59, 64, 47, 51, 156, 57)
chr <- data.frame(Chr = factor(c(1:22, "X", "Y"), levels = c(1:22, "X", "Y")), len = chr_len)
set.seed(31)
genes <- data.frame(
  Gene = paste0("GENE", sprintf("%03d", 1:60)),
  Chr = factor(sample(c(1:22, "X", "Y"), 60, TRUE, prob = chr_len / sum(chr_len)),
               levels = levels(chr$Chr)),
  Pos = runif(60),
  Group = sample(c("上调基因", "下调基因"), 60, TRUE, prob = c(.55, .45))) %>%
  left_join(chr, by = "Chr") %>% mutate(PosMb = Pos * len)
genes$Gene[1:5] <- c("TP53", "MYC", "EGFR", "KRAS", "BRCA1")
ggplot() +
  geom_segment(data = chr, aes(x = 0, xend = len, y = Chr, yend = Chr),
               linewidth = 7, colour = "grey88", lineend = "round") +
  geom_segment(data = genes, aes(x = PosMb, xend = PosMb,
                                 y = as.numeric(Chr) - .42, yend = as.numeric(Chr) + .42,
                                 colour = Group), linewidth = 1.6) +
  ggrepel::geom_text_repel(data = genes[1:5, ],
                           aes(x = PosMb, y = as.numeric(Chr), label = Gene),
                           size = 3.2, fontface = "italic", direction = "y", nudge_y = .75) +
  scale_colour_manual(values = c("上调基因" = "#c4713f", "下调基因" = "#3c6e9e")) +
  scale_y_discrete(limits = rev) +
  labs(x = "染色体位置 (Mb)", y = NULL) +
  theme_classic() + theme(axis.text.y = element_blank(), axis.line.y = element_blank(),
                          legend.position = "top", legend.title = element_blank())
