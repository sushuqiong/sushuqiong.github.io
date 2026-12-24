library(Seurat.utils)
qUMAP('MS4A1', obj = af)                       # 基因表达 UMAP
clUMAP(ident = 'seurat_clusters', obj = af)     # 聚类 UMAP
qSeuViolin(obj = af, feature = 'percent.mt',
           split.by = 'orig.ident')             # QC 小提琴
