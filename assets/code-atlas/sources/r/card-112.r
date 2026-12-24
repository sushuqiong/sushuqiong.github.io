library(magrittr)
library(ggplot2)
library(dplyr)
inds <- c("疗效", "安全性", "依从性", "经济性", "可及性", "便利性")
df <- data.frame(Indicator = factor(rep(inds, 3), levels = inds),
                 Group = rep(c("方案 A", "方案 B", "方案 C"), each = 6),
                 Score = c(8.5, 7.0, 6.5, 5.0, 7.8, 7.2,
                           7.2, 8.6, 8.0, 6.4, 6.0, 7.6,
                           6.0, 6.8, 7.4, 8.2, 5.4, 6.6))
# 闭合路径：每组末尾补回第一点
df2 <- df %>% group_by(Group) %>% group_modify(~ rbind(.x, .x[1, ])) %>% ungroup()
ggplot(df2, aes(Indicator, Score, group = Group, colour = Group, fill = Group)) +
  geom_polygon(alpha = .12, linewidth = .7) +
  geom_point(data = df, size = 2.2) +
  coord_polar(start = -pi / 6) +
  scale_y_continuous(limits = c(0, 10), breaks = c(2, 4, 6, 8, 10)) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  labs(title = "三种治疗方案的六维评价") +
  theme_minimal(base_size = 12) +
  theme(axis.title = element_blank(), axis.text.y = element_text(size = 8, colour = "grey55"),
        panel.grid.minor = element_blank(),
        legend.position = "bottom", legend.title = element_blank(),
        plot.title = element_text(face = "bold", size = 14, hjust = .5))
