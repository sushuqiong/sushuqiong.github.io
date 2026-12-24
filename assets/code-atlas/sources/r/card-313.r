# library(infercnv)
# counts <- GetAssayData(seu, layer = "counts")
# anno <- data.frame(cell = colnames(seu), type = seu$cell_type)
# obj <- CreateInfercnvObject(raw_counts_matrix = counts,
#                             annotations_file = anno,
#                             gene_order_file = "gene_order.txt",
#                             ref_group_names = c("Endothelial", "Fibroblast"))
# obj <- infercnv::run(obj, cutoff = 0.1, out_dir = "infercnv_out",
#                      cluster_by_groups = TRUE, HMM = TRUE)
cat("参考组选明确正常的细胞（内皮/成纤维）；HMM = TRUE 报 CNV 区间\n")
