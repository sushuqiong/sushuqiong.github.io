library(ggplot2)
set.seed(7)
df <- data.frame(
  Group = rep(c("Normal", "Stage I", "Stage II", "Stage III"), each = 40),
  value = c(rnorm(40, 6, 1.2), rnorm(40, 7.6, 1.5), rnorm(40, 8.6, 1.8), rnorm(40, 10.2, 2.2)))
df$Group <- factor(df$Group, levels = c("Normal", "Stage I", "Stage II", "Stage III"))
ggplot(df, aes(Group, value, fill = Group)) +
  geom_boxplot(width = .6, outlier.shape = NA, alpha = .8, linewidth = .35) +
  coord_polar() +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80", "#8f959b")) +
  labs(title = "极坐标箱式图", x = NULL, y = NULL) +
  theme_classic(base_size = 12) +
  theme(axis.text = element_blank(), axis.ticks = element_blank(),
        axis.line = element_blank(), axis.title = element_blank(),
        legend.position = "top", legend.title = element_blank(),
        panel.grid.major.y = element_line(colour = "grey90", linewidth = .3))
