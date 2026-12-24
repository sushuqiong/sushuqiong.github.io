library(Seurat)
counts <- Read10X('filtered_feature_bc_matrix/')
seu <- CreateSeuratObject(counts, project = 'GC',
                          min.cells = 3, min.features = 200)
