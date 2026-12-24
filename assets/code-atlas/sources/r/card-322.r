library(magrittr)
library(ggplot2); library(dplyr)
set.seed(61)
genes <- c("EPCAM", "KRT19", "PTPRC", "CD3D", "CD79A", "COL1A1", "PECAM1")
cts <- c("Epithelial", "T cell", "B cell", "Fibroblast", "Endothelial")
df <- expand.grid(Gene = genes, Cell = cts) %>%
  mutate(pct = runif(n(), .05, .95),
         avg = rnorm(n(), 0, 1) + ifelse(
           (Gene %in% c("EPCAM","KRT19") & Cell == "Epithelial") |
           (Gene %in% c("PTPRC","CD3D") & Cell == "T cell") |
           (Gene == "CD79A" & Cell == "B cell") |
           (Gene == "COL1A1" & Cell == "Fibroblast") |
           (Gene == "PECAM1" & Cell == "Endothelial"), 2, 0))
ggplot(df, aes(Cell, Gene)) +
  geom_point(aes(size = pct, colour = avg)) +
  scale_colour_gradient2(low = "#3c6e9e", mid = "grey95", high = "#c4713f") +
  scale_size_continuous(range = c(0, 8), labels = scales::percent) +
  theme_classic() + theme(axis.text.x = element_text(angle = 45, hjust = 1))
