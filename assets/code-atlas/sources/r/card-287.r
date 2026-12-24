set.seed(287)
library(ggplot2)
df <- data.frame(x = rnorm(80, 100, 20), y = rnorm(80, 50, 10))
ggplot(df, aes(x, y)) +
  geom_point(colour = "#3c6e9e") +
  scale_x_continuous(breaks = seq(60, 140, 20),
                     labels = paste0(seq(60, 140, 20), " U"),
                     limits = c(50, 150),
                     expand = c(.02, .02)) +
  scale_y_log10() +                       # 对数轴
  annotation_logticks(sides = "l") +
  theme_classic()
