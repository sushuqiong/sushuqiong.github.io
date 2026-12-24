library(magrittr)
library(ggplot2); library(dplyr)
set.seed(42)
celltypes <- c("T 细胞", "B 细胞", "NK", "单核", "巨噬", "内皮")
n <- 1200
markers <- data.frame(
  celltype = sample(celltypes, n, TRUE),
  gene = paste0("GENE", 1:n),
  avg_log2FC = rnorm(n, 0, .6),
  p_val = pmax(runif(n)^3, 1e-12))
filtered <- markers %>%
  filter(p_val < .05, abs(avg_log2FC) >= .25) %>%
  group_by(celltype) %>%
  mutate(rank = rank(-abs(avg_log2FC)),
         label = ifelse(rank <= 3, gene, "")) %>%
  ungroup() %>%
  mutate(direction = ifelse(avg_log2FC > 0, "上调", "下调"))
ggplot(filtered, aes(avg_log2FC, -log10(p_val), colour = direction)) +
  geom_point(size = .9, alpha = .55) +
  facet_wrap(~ celltype, nrow = 2) +
  geom_vline(xintercept = 0, linetype = "dashed", colour = "grey55") +
  geom_text(data = filter(filtered, label != ""), aes(label = label),
            size = 2.2, vjust = -.8, check_overlap = TRUE, show.legend = FALSE) +
  scale_colour_manual(values = c("上调" = "#c4713f", "下调" = "#3c6e9e")) +
  labs(x = "avg log2FC", y = expression(-log[10] * P), colour = NULL) +
  theme_classic(base_size = 11) +
  theme(strip.background = element_blank(),
        strip.text = element_text(size = 9.5))
