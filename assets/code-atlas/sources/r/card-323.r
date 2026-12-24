# qs 格式（推荐）
# library(qs)
# qsave(seu, "seu.qs")           # 比 saveRDS 快且小
# seu <- qread("seu.qs")
# # 裁剪后保存：去掉不需要的 assay
# seu_slim <- DietSeurat(seu, assays = "RNA", dimreducs = "umap")
# # 转 h5ad 给 Python 同事（需 anndataR，R >= 4.5）
# library(anndataR)
# write_h5ad(seu, "seu.h5ad")
cat("DietSeurat 裁剪 + qsave 是分享大对象的最佳组合\n")
