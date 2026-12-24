library(magrittr)
# library(phyloseq); library(vegan); library(ggplot2)
# dist_bray <- phyloseq::distance(ps_rel, method = "bray")
# pcoa <- ordinate(ps_rel, method = "PCoA", distance = dist_bray)
# plot_ordination(ps_rel, pcoa, color = "Group") +
#   stat_ellipse(level = .68) + theme_classic()
# # PERMANOVA 检验
# meta <- data.frame(sample_data(ps_rel))
# adonis2(dist_bray ~ Group, data = meta)
# # 组内离散度检验（PERMANOVA 的前提）
# betadisper(dist_bray, meta$Group) %>% permutest()
cat("betadisper 显著时 PERMANOVA 结果要慎读\n")
