library(magrittr)
library(ggplot2); library(dplyr); library(ggrepel)
set.seed(261)
df <- data.frame(Gene = paste0("G", 1:2000), logFC = rnorm(2000, 0, 1.1))
df$p <- 2^(-abs(df$logFC) * 2.2 + rnorm(2000, 3, 1.4))
df <- df %>% mutate(p = pmin(pmax(p, 1e-12), 1), neglog = -log10(p),
                    reg = case_when(logFC > 1 & p < .05 ~ "上调",
                                    logFC < -1 & p < .05 ~ "下调", TRUE ~ "不显著"))
lab <- df %>% filter(p < 1e-8, abs(logFC) > 1.8) %>% slice_max(neglog, n = 8)
ggplot(df, aes(logFC, neglog, colour = reg)) +
  geom_point(size = .8, alpha = .6) +
  geom_vline(xintercept = c(-1, 1), linetype = "22", colour = "grey55") +
  geom_hline(yintercept = -log10(.05), linetype = "22", colour = "grey55") +
  geom_point(data = lab, size = 1.6) +
  geom_text_repel(data = lab, aes(label = Gene), size = 2.6, max.overlaps = 20) +
  scale_colour_manual(values = c("上调" = "#c4713f", "下调" = "#3c6e9e", "不显著" = "grey80")) +
  labs(x = expression(log[2]~"FC"), y = expression(-log[10]~"P")) +
  theme_classic() + theme(legend.position = "top", legend.title = element_blank())
