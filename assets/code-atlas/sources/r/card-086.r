library(scTenifoldKnk)
# wt：SingleCellExperiment 格式的对照单细胞矩阵
result <- scTenifoldKnk(count = wt_matrix, gKO = 'Gene_X',
                        qc_mtThreshold = 0.1, qc_minLSize = 1000,
                        nc_nNet = 10, nc_nCells = 500,
                        td_K = 3, ma_nDim = 30)
