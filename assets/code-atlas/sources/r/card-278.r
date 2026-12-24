set.seed(278)
library(ggplot2)
df <- data.frame(x = rnorm(100, 10, 2), y = rnorm(100, 5, 1))
ggplot(df, aes(x, y)) +
  geom_point(alpha = .5, colour = "#3c6e9e") +
  annotate("rect", xmin = 8, xmax = 12, ymin = 4, ymax = 6,
           fill = "#c4713f", alpha = .12) +
  annotate("segment", x = 12, xend = 13.5, y = 6, yend = 6.5,
           arrow = arrow(length = unit(.2, "cm")), colour = "grey30") +
  annotate("text", x = 13.6, y = 6.6, label = "关注区间", hjust = 0, size = 3.5) +
  annotate("curve", x = 8, xend = 10, y = 3.5, yend = 4.5,
           curvature = .3, colour = "#4f8a80") +
  theme_classic()
