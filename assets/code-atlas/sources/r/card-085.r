cds <- preprocess_cds(cds, num_dim = 50)
cds <- reduce_dimension(cds)
cds <- cluster_cells(cds)
cds <- learn_graph(cds)
cds <- order_cells(cds)  # 交互选起点
plot_cells(cds, color_cells_by = 'pseudotime')
