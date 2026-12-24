library(ggplot2)
d2 <- data.frame(time = c(0, 2, 4, 7, 9, 12, 15, 18, 21, 24),
                 grp = rep(c("A 组", "B 组"), each = 10),
                 v = c(10, 10, 9, 9, 8, 8, 7, 7, 7, 6,
                       10, 10, 10, 9, 9, 8, 6, 5, 4, 4))
ggplot(d2, aes(time, v, colour = grp)) +
  geom_step(linewidth = .9) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f")) +
  labs(title = "阶梯线图（分组比较）", x = "时间 (周)", y = "评分") +
  theme_classic(base_size = 12) +
  theme(legend.position = c(.85, .8), legend.title = element_blank())
