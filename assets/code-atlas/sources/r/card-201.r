library(magrittr)
library(ggplot2); library(dplyr); library(tidyr)
cancers <- c("ACC","BLCA","BRCA","CESC","COAD","GBM","HNSC","KIRC",
             "KIRP","LIHC","LUAD","LUSC","OV","PRAD","STAD","THCA")
metrics <- c("免疫评分", "基质评分", "TMB", "MSI", "M2 巨噬细胞", "CD8 T 细胞")
set.seed(562)
cor_m <- matrix(runif(16 * 6, -0.6, 0.6), nrow = 16, dimnames = list(cancers, metrics))
cor_m["LIHC", "M2 巨噬细胞"] <- 0.62; cor_m["COAD", "TMB"] <- 0.48
p_m <- matrix(runif(16 * 6, .001, .3), nrow = 16); p_m[abs(cor_m) > .45] <- .002
hm <- as.data.frame(cor_m) %>% mutate(Cancer = rownames(.)) %>%
  pivot_longer(-Cancer, names_to = "Metric", values_to = "r") %>%
  left_join(as.data.frame(p_m) %>% mutate(Cancer = rownames(.)) %>%
              pivot_longer(-Cancer, names_to = "Metric", values_to = "P"),
            by = c("Cancer", "Metric")) %>%
  mutate(star = case_when(P < .001 ~ "***", P < .01 ~ "**", P < .05 ~ "*", TRUE ~ ""),
         Cancer = factor(Cancer, levels = rev(cancers)))
ggplot(hm, aes(Metric, Cancer, fill = r)) +
  geom_tile(colour = "white", linewidth = .5) +
  geom_text(aes(label = paste0(sprintf("%.2f", r), star)), size = 2.5) +
  scale_fill_gradient2(low = "#3c6e9e", mid = "white", high = "#c4713f",
                       midpoint = 0, limits = c(-.7, .7), name = "Spearman r") +
  theme_minimal() + theme(panel.grid = element_blank(), axis.title = element_blank())
