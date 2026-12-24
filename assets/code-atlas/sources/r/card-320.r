# library(Seurat); library(DESeq2)
# counts <- AggregateExpression(seu, group.by = c("sample", "cell_type"),
#                               return.seurat = FALSE)$RNA
# # 取某细胞类型
# ct <- counts[, grepl("CD8 T", colnames(counts))]
# meta <- data.frame(sample = sub("_.*", "", colnames(ct)),
#                    group = sub("_.*", "", colnames(ct)))
# meta$group <- ifelse(grepl("T", meta$sample), "Tumor", "Normal")
# dds <- DESeqDataSetFromMatrix(ct, meta, ~ group)
# dds <- DESeq(dds)
# res <- results(dds)
cat("细胞水平直接 FindMarkers 会把细胞当独立样本，P 值虚低\n")
