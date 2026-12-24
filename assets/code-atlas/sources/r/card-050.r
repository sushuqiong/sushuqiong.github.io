library(pathview)
gene_fc <- deg_filtered$log2FoldChange
names(gene_fc) <- deg_filtered$ENTREZID
pathview(gene.data = gene_fc, pathway.id = 'hsa04064',
         species = 'hsa', limit = list(gene = 2))
