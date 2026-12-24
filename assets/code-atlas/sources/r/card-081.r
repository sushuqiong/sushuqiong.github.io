library(Seurat.utils)
af <- readRDS('af.rds')
af <- UpdateSeuratObjectProperly(af)
af <- processSeuratObject(af, update_gene_symbols = FALSE,
                          precompute = TRUE, compute = TRUE)
