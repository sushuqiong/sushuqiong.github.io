library(ggplot2)
tr <- data.frame(time = factor(rep(c("基线", "8 周", "16 周"), each = 4),
                               levels = c("基线", "8 周", "16 周")),
                 grp = rep(c("A 组", "B 组", "C 组", "D 组"), 3),
                 m = c(100, 96, 88, 104, 82, 90, 76, 98, 68, 84, 66, 92))
ggplot(tr, aes(as.numeric(time), m, group = grp, colour = grp)) +
  geom_line(linewidth = .7, arrow = arrow(length = unit(.12, "cm"), type = "closed")) +
  geom_point(size = 2) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80", "grey45")) +
  scale_x_continuous(breaks = 1:3, labels = levels(tr$time), expand = expansion(add = .25)) +
  labs(title = "哑铃趋势图", x = NULL, y = "评分") +
  theme_classic(base_size = 12) +
  theme(legend.position = "right", legend.title = element_blank())
