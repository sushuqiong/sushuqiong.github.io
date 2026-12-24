library(magrittr)
library(ggplot2); library(dplyr); library(tidyr)
set.seed(241)
genes <- c("CXCL8", "IL6", "STAT3", "MMP9", "VEGFA", "TNF", "JUN", "MYC")
samples <- paste0("S", 1:12)
mat <- matrix(rnorm(length(genes) * 12), nrow = length(genes), dimnames = list(genes, samples))
mat[1:4, 1:6] <- mat[1:4, 1:6] + 1.6
df <- as.data.frame(mat) %>% tibble::rownames_to_column("Gene") %>%
  pivot_longer(-Gene, names_to = "Sample", values_to = "Z")
grp_col <- data.frame(Sample = samples, Group = rep(c("对照", "处理"), each = 6))
grp_row <- data.frame(Gene = genes, Module = rep(c("Module 1", "Module 2"), each = 4))
top_bar <- ggplot(grp_col, aes(Sample, "分组", fill = Group)) +
  geom_tile() + scale_fill_manual(values = c("对照" = "#8f959b", "处理" = "#c4713f")) +
  theme_minimal() + theme(legend.position = "none", axis.text.x = element_blank(),
                          axis.title = element_blank(), panel.grid = element_blank())
p2 <- ggplot(df %>% left_join(grp_col, by = "Sample") %>% left_join(grp_row, by = "Gene"),
             aes(Sample, Gene, fill = Z)) +
  geom_tile(colour = "white") +
  scale_fill_gradient2(low = "#3c6e9e", mid = "white", high = "#c4713f", midpoint = 0) +
  facet_grid(Module ~ ., scales = "free_y", space = "free_y") +
  theme_minimal() + theme(axis.text.x = element_text(angle = 45, hjust = 1),
                          panel.grid = element_blank(), axis.title = element_blank())
library(patchwork); top_bar / p2 + plot_layout(heights = c(1, 12))
