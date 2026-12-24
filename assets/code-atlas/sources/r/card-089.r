library(microeco)
mt <- microtable$new(otu_table = otu, tax_table = tax,
                     sample_table = sam)
mt$tidy_dataset()  # 清理三表不一致的条目
