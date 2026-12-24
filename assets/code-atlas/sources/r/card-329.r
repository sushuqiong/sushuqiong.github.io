library(magrittr)
# library(phyloseq); library(ggplot2); library(dplyr)
# glom <- tax_glom(ps_rel, taxrank = "Phylum")
# df <- psmelt(glom)
# top <- df %>% group_by(Phylum) %>%
#   summarise(m = mean(Abundance)) %>% slice_max(m, n = 8)
# df$Phylum2 <- ifelse(df$Phylum %in% top$Phylum, as.character(df$Phylum), "其他")
# ggplot(df, aes(Sample, Abundance, fill = Phylum2)) +
#   geom_col(width = .85) +
#   facet_grid(~ Group, scales = "free_x", space = "free_x") +
#   theme_classic() +
#   theme(axis.text.x = element_blank())
cat("psmelt 把 phyloseq 转成长表进 ggplot；TopN + 其他合并\n")
