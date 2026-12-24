library(magrittr)
library(ggplot2); library(dplyr); library(tidyr)
set.seed(241)
genes <- c("CXCL8", "IL6", "STAT3", "MMP9", "VEGFA", "TNF", "JUN", "MYC")
samples <- paste0("S", 1:12)
mat <- matrix(rnorm(length(genes) * 12), nrow = length(genes),
              dimnames = list(genes, samples))
mat[1:4, 1:6] <- mat[1:4, 1:6] + 1.6
df <- as.data.frame(mat) %>% tibble::rownames_to_column("Gene") %>%
  pivot_longer(-Gene, names_to = "Sample", values_to = "Z") %>%
  mutate(Gene = factor(Gene, levels = rev(genes)))
ggplot(df, aes(Sample, Gene, fill = Z)) +
  geom_tile(colour = "white", linewidth = .5) +
  geom_text(aes(label = sprintf("%.1f", Z)), size = 2.1,
            colour = ifelse(abs(df$Z) > 1.3, "white", "grey25")) +
  scale_fill_gradient2(low = "#3c6e9e", mid = "white", high = "#c4713f",
                       midpoint = 0, name = "Z-score") +
  theme_minimal() + theme(axis.text.x = element_text(angle = 45, hjust = 1))
