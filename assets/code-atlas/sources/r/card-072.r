library(hdWGCNA); library(Seurat)
seu <- SetupForWGCNA(seu, gene_select = 'fraction', fraction = 0.05, wgcna_name = 'demo')
seu <- MetacellsByGroups(seu, group.by = c('cell_type', 'sample'),
                         k = 25, max_shared = 10, ident.group = 'cell_type')
seu <- NormalizeMetacells(seu)
