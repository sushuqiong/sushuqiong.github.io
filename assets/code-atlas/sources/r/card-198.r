library(magrittr)
library(ggplot2); library(dplyr)
set.seed(551)
cancers <- c("ACC","BLCA","BRCA","CESC","COAD","GBM","HNSC","KIRC",
             "KIRP","LIHC","LUAD","LUSC","OV","PRAD","STAD","THCA")
fc <- c(1.8, 1.2, -0.6, 2.1, 1.5, 0.4, 1.5, -1.9, -0.3, 1.1, 0.9, 1.6, -0.8, -1.2, 0.5, -0.2)
mk <- function(ca, d, n_t = 60, n_n = 40)
  data.frame(Cancer = ca, Group = rep(c("Tumor", "Normal"), c(n_t, n_n)),
             Expr = c(rnorm(n_t, 6 + d, 1.1), rnorm(n_n, 6, 1.0)))
expr <- bind_rows(lapply(seq_along(cancers), function(i) mk(cancers[i], fc[i])))
expr$Group <- factor(expr$Group, levels = c("Normal", "Tumor"))
expr$Cancer <- factor(expr$Cancer, levels = cancers)
stat <- expr %>% group_by(Cancer) %>%
  summarise(P = wilcox.test(Expr[Group == "Tumor"], Expr[Group == "Normal"])$p.value,
            ymax = max(Expr) + .4, .groups = "drop") %>%
  mutate(star = case_when(P < .001 ~ "***", P < .01 ~ "**", P < .05 ~ "*", TRUE ~ "ns"))
ggplot(expr, aes(Cancer, Expr, fill = Group)) +
  geom_boxplot(width = .68, outlier.shape = NA, position = position_dodge(.75)) +
  geom_text(data = stat, aes(Cancer, ymax, label = star), inherit.aes = FALSE, size = 4) +
  scale_fill_manual(values = c("Normal" = "#8f959b", "Tumor" = "#c4713f")) +
  labs(y = "表达量 (log2 TPM+1)", x = NULL, fill = NULL) +
  theme_classic() + theme(legend.position = "top")
