set.seed(280)
library(ggplot2)
df <- data.frame(month = 1:12,
                 cases = round(runif(12, 50, 200)),
                 rate = runif(12, .3, .8))
k <- 150                                   # 缩放系数
ggplot(df, aes(month)) +
  geom_col(aes(y = cases), fill = "#9dbfd8", width = .6) +
  geom_line(aes(y = rate * k), colour = "#c4713f", linewidth = 1) +
  geom_point(aes(y = rate * k), colour = "#c4713f") +
  scale_y_continuous(name = "病例数",
                     sec.axis = sec_axis(~ . / k, name = "阳性率",
                                         labels = scales::percent)) +
  theme_classic()
