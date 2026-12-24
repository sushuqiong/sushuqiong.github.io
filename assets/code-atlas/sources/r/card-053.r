library(ggplot2); library(ggforce)
set.seed(53)
df <- data.frame(x = runif(300, 0, 40))
df$y <- sin(df$x / 4) * 2 + rnorm(300, 0, .25)
ggplot(df, aes(x, y)) +
  geom_point(size = 1.3, colour = "#3c6e9e", alpha = .7) +
  geom_smooth(method = "loess", formula = y ~ x, se = FALSE,
              colour = "#c4713f", linewidth = .9) +
  facet_zoom(x = x > 10 & x < 20) +
  labs(subtitle = "下方子图 = 上方阴影区（x 在 10~20）的放大，连线指向两端") +
  theme_classic(base_size = 12) +
  theme(plot.subtitle = element_text(size = 9.5, colour = "grey35"))
