# library(SoupX)
# sc <- load10X("cellranger_outs/")      # 需要原始+过滤两个矩阵
# sc <- setClusters(sc, seu$cell_type)
# sc <- autoEstCont(sc)                  # 估计污染比例
# out <- adjustCounts(sc)                # 校正后的 counts
# seu_clean <- CreateSeuratObject(out)
cat("污染比例 rho 一般 1-10%；超过 20% 说明样本质量差\n")
