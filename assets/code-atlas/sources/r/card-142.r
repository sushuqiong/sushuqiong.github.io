library(ggplot2); library(ggforce)
k <- 6
ang <- seq(90, 90 - 360, length.out = k + 1)[1:k] * pi / 180
shapes <- data.frame(
  Set = paste0("Set", 1:k),
  x0 = cos(ang) * 1.05, y0 = sin(ang) * 1.05, a = ang,
  only = c(112, 96, 84, 73, 61, 58))
ggplot() +
  geom_circle(aes(x0 = 0, y0 = 0, r = .62), fill = "grey96", colour = "grey40") +
  geom_ellipse(data = shapes, aes(x0 = x0, y0 = y0, a = .78, b = .40,
                                  angle = a, fill = Set), alpha = .55) +
  geom_text(aes(0, 0, label = 214), size = 5, fontface = "bold") +
  geom_text(data = shapes, aes(cos(a) * 1.42, sin(a) * 1.42, label = only), size = 4.4) +
  geom_text(data = shapes, aes(cos(a) * 1.72, sin(a) * 1.72, label = Set), size = 3.6) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80", "#c9a227", "#7b6b9e", "#8f959b")) +
  coord_equal(xlim = c(-2.1, 2.1), ylim = c(-2.1, 2.1)) +
  theme_void() + theme(legend.position = "none")
