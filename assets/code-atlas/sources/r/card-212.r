library(magrittr)
library(ggplot2); library(dplyr); library(tidyr); library(patchwork)
set.seed(601)
genes <- c("TP53","KRAS","EGFR","PIK3CA","APC","PTEN","BRAF","MYC","RB1","CDKN2A","ARID1A","SMAD4")
mut_types <- c("错义突变", "移码突变", "无义突变", "剪接位点", "扩增", "缺失")
prev <- c(.55,.45,.38,.3,.28,.22,.18,.16,.13,.11,.09,.08)
n_s <- 60
mut <- matrix("无突变", n_s, 12, dimnames = list(paste0("P", 1:n_s), genes))
for (j in seq_along(genes)) {
  hit <- runif(n_s) < prev[j]
  mut[hit, j] <- sample(mut_types, sum(hit), TRUE, c(.55,.12,.12,.08,.08,.05))
}
sample_ord <- names(sort(rowSums(mut != "无突变"), decreasing = TRUE))
gene_ord <- names(sort(colSums(mut != "无突变"), decreasing = TRUE))
mlong <- as.data.frame(mut) %>% mutate(Sample = rownames(.)) %>%
  pivot_longer(-Sample, names_to = "Gene", values_to = "Type") %>%
  mutate(Sample = factor(Sample, levels = sample_ord),
         Gene = factor(Gene, levels = rev(gene_ord)))
mut_col <- c("错义突变" = "#3c6e9e", "移码突变" = "#c4713f", "无义突变" = "#7b6b9e",
             "剪接位点" = "#c9a227", "扩增" = "#b25b4b", "缺失" = "#4f8a80", "无突变" = "grey95")
pmain <- ggplot(mlong, aes(Sample, Gene, fill = Type)) +
  geom_tile(colour = "white", linewidth = .3) +
  scale_fill_manual(values = mut_col, name = NULL, breaks = mut_types) +
  theme_minimal() + theme(axis.text.x = element_blank(), panel.grid = element_blank(),
                          axis.title = element_blank(),
                          axis.text.y = element_text(face = "italic", size = 8.5),
                          legend.position = "bottom")
tmb <- data.frame(Sample = factor(sample_ord, levels = sample_ord),
                  N = rowSums(mut != "无突变")[sample_ord])
ptop <- ggplot(tmb, aes(Sample, N)) + geom_col(fill = "#8f959b", width = .8) +
  theme_minimal() + theme(axis.text.x = element_blank(), axis.title.x = element_blank(),
                          panel.grid = element_blank())
grate <- data.frame(Gene = factor(rev(gene_ord), levels = rev(gene_ord)),
                    Rate = colSums(mut != "无突变")[rev(gene_ord)] / n_s)
pright <- ggplot(grate, aes(Rate, Gene)) + geom_col(fill = "#3c6e9e", width = .75) +
  theme_minimal() + theme(axis.text.y = element_blank(), panel.grid = element_blank(),
                          axis.title = element_blank())
ptop + plot_spacer() + pmain + pright +
  plot_layout(nrow = 2, heights = c(1, 4), widths = c(4, 1))
