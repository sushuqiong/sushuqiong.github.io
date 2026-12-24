library(WGCNA)
# 假设已有 dat（表达矩阵）与 net（blockwiseModules 结果）
# 导出目标模块（如 blue）到 Cytoscape
# mod <- "blue"
# genes <- names(net$colors)[net$colors == which(names(table(net$colors)) == mod)]
# TOM <- TOMsimilarityFromExpr(dat, power = 6)
# exportNetworkToCytoscape(TOM[genes, genes],
#   edgeFile = "edges.txt", nodeFile = "nodes.txt",
#   weighted = TRUE, threshold = .02)
# 内存不够时用 top 连接度过滤：
# deg <- rowSums(TOM[genes, genes]); top <- names(sort(deg, decreasing = TRUE))[1:200]
cat("见注释：TOMsimilarityFromExpr + exportNetworkToCytoscape\n")
