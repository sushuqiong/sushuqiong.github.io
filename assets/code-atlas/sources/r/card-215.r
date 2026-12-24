# 安装：请参考 anndataR 与 rhdf5 官方文档
library(anndataR)
library(SeuratObject)
# rds (Seurat) -> h5ad
seu <- readRDS("obj.rds")
write_h5ad(seu, "obj.h5ad")
# 等价写法：先转 AnnData 再写出
adata <- as_AnnData(seu)
write_h5ad(adata, "obj.h5ad")
