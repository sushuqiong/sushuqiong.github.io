library(igraph)
set.seed(74)
n_hub <- 6; n_other <- 20
g <- make_empty_graph(n = n_hub + n_other, directed = FALSE)
g <- set_vertex_attr(g, "name",
                     value = c(paste0("Hub", 1:n_hub), paste0("G", 1:n_other)))
edges <- c()
for (h in 1:n_hub) {
  targets <- sample((n_hub + 1):(n_hub + n_other), 5)
  edges <- c(edges, as.vector(rbind(h, targets)))
}
g <- add_edges(g, edges)
hub <- grepl("Hub", V(g)$name)
V(g)$color <- ifelse(hub, "#c4713f", "#3c6e9e")
V(g)$size <- ifelse(hub, 9, 4)
plot(g, layout = layout_with_fr(g), vertex.label.cex = .7,
     vertex.label.color = "grey15", edge.color = "grey80",
     main = "模块 hub 基因网络")
