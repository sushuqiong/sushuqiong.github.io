library(magrittr)
library(ggplot2); library(dplyr)
set.seed(251)
genes <- c("CXCL8", "IL6", "STAT3", "MMP9", "VEGFA", "TNF", "JUN", "FOS", "MYC", "EGFR")
df <- expand.grid(Gene = genes, Sample = paste0("T", 1:16)) %>%
  mutate(Z = rnorm(n()) + ifelse(as.numeric(factor(Gene)) <= 4, .8, -.3),
         Gene = factor(Gene, levels = genes))
ggplot(df, aes(Sample, Gene, fill = Z)) +
  geom_tile(colour = "white", linewidth = .35) +
  coord_polar(start = -pi / 2) +
  scale_fill_gradient2(low = "#3c6e9e", mid = "white", high = "#c4713f",
                       midpoint = 0, name = "Z-score") +
  theme_minimal() + theme(panel.grid = element_blank(), axis.title = element_blank(),
                          axis.text.x = element_blank())
