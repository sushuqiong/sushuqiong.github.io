library(phyloseq)
ps <- phyloseq(otu_table(otu_mat, taxa_are_rows = TRUE),
               tax_table(as.matrix(tax_mat)),
               sample_data(sample_df))
ps
