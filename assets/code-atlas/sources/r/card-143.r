library(ggplot2)
set.seed(151)
k <- 6
ang <- seq(90, 90 - 360, length.out = k + 1)[1:k] * pi / 180
hub <- data.frame(x = 0, y = 0, lab = "共有\n214")
nodes <- data.frame(Set = paste0("S", 1:k),
                    x = cos(ang) * 1.6, y = sin(ang) * 1.6,
                    n = c(112, 96, 84, 73, 61, 58))
edges <- data.frame(x = 0, y = 0, xend = nodes$x * .62, yend = nodes$y * .62)
ggplot() +
  geom_segment(data = edges, aes(x, y, xend = xend, yend = yend), colour = "grey80") +
  geom_point(data = nodes, aes(x, y, size = n, fill = Set), shape = 21, colour = "white", stroke = 1) +
  geom_text(data = nodes, aes(x, y, label = Set), size = 3.4, vjust = -1.9) +
  geom_point(data = hub, aes(x, y), size = 26, shape = 21, fill = "#1f4e79", colour = "white") +
  geom_text(data = hub, aes(x, y, label = lab), colour = "white", size = 3.4, fontface = "bold") +
  scale_size_area(max_size = 16) +
  coord_equal(xlim = c(-2.4, 2.4), ylim = c(-2.4, 2.4)) +
  theme_void() + theme(legend.position = "none")
