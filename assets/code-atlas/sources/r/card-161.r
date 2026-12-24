library(ggplot2); library(ggforce); library(dplyr)
set.seed(201)
mk <- function(rg, n, mx, my) data.frame(Region = rg, x = rnorm(n, mx, .55), y = rnorm(n, my, .55))
vm <- rbind(mk("Asia", 120, 1.2, 1.1), mk("Europe", 90, -1.1, .6),
            mk("Africa", 60, .4, -1.2), mk("America", 70, -.3, -.9))
ggplot(vm, aes(x, y)) +
  geom_voronoi_tile(aes(fill = Region), bound = c(-2.4, 2.4, -2.4, 2.4),
                    colour = "white", alpha = .9) +
  geom_voronoi_segment(bound = c(-2.4, 2.4, -2.4, 2.4), colour = "white", linewidth = .3) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80", "#c9a227")) +
  coord_equal() + theme_void() +
  theme(legend.position = "right", legend.title = element_blank())
