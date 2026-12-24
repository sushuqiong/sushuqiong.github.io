library(monocle3)
expression_matrix <- GetAssayData(seurat_obj, assay = 'RNA', slot = 'counts')
cell_metadata <- seurat_obj@meta.data
gene_metadata <- data.frame(gene_short_name = rownames(expression_matrix),
                            row.names = rownames(expression_matrix))
cds <- new_cell_data_set(expression_matrix,
                         cell_metadata = cell_metadata,
                         gene_metadata = gene_metadata)
