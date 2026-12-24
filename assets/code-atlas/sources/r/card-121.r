library(ggplot2)
rd <- data.frame(Grp = rep(c("A", "B", "C"), each = 6),
                 x = rep(1:6, 3),
                 y = c(c(2, 5, 3, 7, 4, 6), c(3, 8, 5, 9, 6, 7), c(1, 4, 6, 5, 8, 9)))
ggplot(rd, aes(factor(x), y)) +
  geom_segment(aes(xend = factor(x), y = 0, yend = y, colour = Grp),
               linewidth = .45, linetype = "22") +
  geom_point(aes(colour = Grp, size = y), shape = 21, fill = "white", stroke = 1.2) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  scale_size_continuous(range = c(1.5, 5)) +
  labs(title = "雨滴图", x = "时间点", y = "浓度") +
  theme_classic(base_size = 12) +
  theme(legend.position = "right", legend.title = element_blank(),
        panel.grid.major.y = element_line(colour = "grey93", linewidth = .3))
