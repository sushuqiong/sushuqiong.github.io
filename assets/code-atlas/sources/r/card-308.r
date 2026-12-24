library(magrittr)
# library(Seurat); library(dplyr); library(ggplot2)
# prop <- table(seu$cell_type, seu$sample) %>% prop.table(margin = 2)
# df <- as.data.frame(prop)
# colnames(df) <- c("Cell", "Sample", "Prop")
# df$Group <- ifelse(grepl("T", df$Sample), "Tumor", "Normal")
# ggplot(df, aes(Cell, Prop, fill = Group)) +
#   geom_boxplot(outlier.size = .8) +
#   theme_classic() +
#   theme(axis.text.x = element_text(angle = 45, hjust = 1))
# # 统计检验
# df %>% group_by(Cell) %>%
#   summarise(P = wilcox.test(Prop[Group == "Tumor"], Prop[Group == "Normal"])$p.value)
cat("构成比数据有定和约束，严谨做法是 scCODA 或 Dirichlet 回归\n")
