library(ggplot2)
g <- data.frame(Task = c("样本收集", "建库测序", "数据质控", "差异分析", "功能富集", "文章撰写"),
                Start = c(1, 4, 6, 8, 10, 12), End = c(5, 8, 7.5, 10, 12.5, 24),
                Grp = c("实验", "实验", "分析", "分析", "分析", "写作"))
g$Task <- factor(g$Task, levels = rev(g$Task))
ggplot(g, aes(xmin = Start, xmax = End, y = Task, fill = Grp)) +
  geom_rect(aes(ymin = as.numeric(Task) - .32, ymax = as.numeric(Task) + .32),
            colour = "white", linewidth = .5) +
  scale_fill_manual(values = c("实验" = "#3c6e9e", "分析" = "#c4713f", "写作" = "#4f8a80")) +
  scale_x_continuous(breaks = seq(0, 24, 4), expand = expansion(add = .5)) +
  labs(title = "甘特图（研究进度）", x = "月份", y = NULL) +
  theme_classic(base_size = 12) +
  theme(legend.position = "right", legend.title = element_blank(),
        axis.line.y = element_blank(), axis.ticks.y = element_blank(),
        panel.grid.major.x = element_line(colour = "grey93", linewidth = .3))
