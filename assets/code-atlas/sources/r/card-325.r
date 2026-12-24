# library(phyloseq)
# otu <- otu_table(as.matrix(otu_df), taxa_are_rows = TRUE)
# tax <- tax_table(as.matrix(tax_df))
# sam <- sample_data(meta_df)
# ps <- phyloseq(otu, tax, sam)
# # 过滤低丰度：至少在 5% 样本中出现
# ps_f <- filter_taxa(ps, function(x) sum(x > 0) > 0.05 * nsamples(ps), TRUE)
# # 相对丰度转换
# ps_rel <- transform_sample_counts(ps_f, function(x) x / sum(x))
cat("过滤阈值常用：检出样本数 >= 5% 或平均丰度 > 0.01%\n")
