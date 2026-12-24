library(igraph); library(ggraph); library(ggplot2)
set.seed(181)
g <- sample_pa(60, power = .9, directed = FALSE)
V(g)$name <- paste0("G", seq_len(vcount(g)))
V(g)$module <- as.character(cluster_louvain(g)$membership)
V(g)$deg <- degree(g)
E(g)$sign <- sample(c("正相关", "负相关"), ecount(g), TRUE, prob = c(.7, .3))
E(g)$r <- runif(ecount(g), .3, .95)
ggraph(g, layout = "fr") +
  geom_edge_link(aes(colour = sign, edge_width = r), alpha = .55) +
  geom_node_point(aes(size = deg, fill = module), shape = 21, colour = "white", stroke = .8) +
  geom_node_text(aes(label = ifelse(deg >= 5, name, "")), repel = TRUE, size = 2.6) +
  scale_edge_colour_manual(values = c("正相关" = "#c4713f", "负相关" = "#3c6e9e")) +
  scale_edge_width_continuous(range = c(.25, 1.1), guide = "none") +
  scale_size_continuous(range = c(2, 7)) +
  labs(edge_colour = NULL, fill = "模块", size = "连接度") +
  theme_void()
