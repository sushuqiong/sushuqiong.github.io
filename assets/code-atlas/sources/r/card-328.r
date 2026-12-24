# 方法 1：microbiomeMarker 包（纯 R 实现）
# library(microbiomeMarker)
# mm <- run_lefse(ps, group = "Group", taxa_rank = "Genus",
#                 norm = "CPM", kw_cutoff = .05, lda_cutoff = 2)
# plot_ef_bar(mm)
# # 方法 2：galaxy/hutlab 在线 LEfSe，导出结果后 ggplot 重画
# # lda_df <- read.csv("lefse_result.csv")
# # ggplot(lda_df, aes(LDA, Taxon, fill = Group)) + geom_col()
cat("LDA > 2（或 3）+ KW 检验 P < 0.05 双重过滤\n")
