library(WGCNA); library(igraph); library(ggraph); library(ggplot2)
set.seed(71)
MEs <- matrix(rnorm(40 * 8), 40, 8, dimnames = list(NULL, paste0("ME", 1:8)))
MEs[, 2] <- MEs[, 1] * .8 + rnorm(40, 0, .45)
MEs[, 3] <- MEs[, 1] * .6 + rnorm(40, 0, .55)
MEs[, 5] <- MEs[, 4] * -.7 + rnorm(40, 0, .5)
r <- cor(MEs)
diag(r) <- 0
idx <- which(upper.tri(r), arr.ind = TRUE)
idx <- idx[order(-abs(r[idx])), ][1:12, ]        # 取最相关的 12 条边
edges <- data.frame(from = colnames(r)[idx[, 1]], to = colnames(r)[idx[, 2]],
                    w = r[idx])
g <- graph_from_data_frame(edges, vertices = data.frame(name = colnames(r)),
                           directed = FALSE)
set.seed(3)
ggraph(g, layout = "fr") +
  geom_edge_link(aes(width = abs(w), colour = w > 0), alpha = .75) +
  scale_edge_width(range = c(.5, 2.2), guide = "none") +
  scale_edge_colour_manual(values = c("TRUE" = "#c4713f", "FALSE" = "#3c6e9e"),
                           labels = c("负相关", "正相关"), name = NULL) +
  geom_node_point(size = 8, colour = "#2f5d80") +
  geom_node_text(aes(label = name), colour = "white", size = 3.1) +
  theme_void(base_size = 11) +
  theme(legend.position = "bottom")
