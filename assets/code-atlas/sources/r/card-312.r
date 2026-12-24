library(magrittr)
# library(monocle3); library(SeuratWrappers)
# cds <- as.cell_data_set(seu)
# cds <- cluster_cells(cds) %>% learn_graph()
# plot_cells(cds, color_cells_by = "partition")
# # 选起点后算拟时序
# cds <- order_cells(cds)   # 交互选根节点
# plot_cells(cds, color_cells_by = "pseudotime")
# # 沿拟时序变化的基因
# genes <- graph_test(cds, neighbor_graph = "principal_graph")
cat("起点选干性/增殖最强的簇；graph_test 找轨迹相关基因\n")
