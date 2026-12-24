library(ggplot2)
teams <- c("通路 A", "通路 B", "通路 C", "通路 D", "通路 E", "通路 F")
ranks <- data.frame(
  Period = factor(rep(c("2019", "2020", "2021", "2022", "2023"), each = 6),
                  levels = c("2019", "2020", "2021", "2022", "2023")),
  Team = rep(teams, 5),
  Rank = c(3, 1, 6, 2, 5, 4,   1, 2, 4, 3, 6, 5,   2, 3, 1, 5, 4, 6,
           4, 1, 2, 6, 3, 5,   1, 4, 3, 2, 6, 5))
ggplot(ranks, aes(Period, Rank, group = Team, colour = Team)) +
  geom_line(linewidth = 1, alpha = .85) +
  geom_point(size = 3.4) +
  geom_text(aes(label = Rank), colour = "white", size = 2.8, fontface = "bold") +
  scale_y_reverse(breaks = 1:6, expand = expansion(add = .5)) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80", "#c9a227", "#7b6b9e", "#8f959b")) +
  labs(title = "六条通路关注度的排名变化", x = NULL, y = "排名") +
  theme_classic(base_size = 12) +
  theme(axis.line.y = element_blank(), axis.ticks.y = element_blank(),
        panel.grid.major.y = element_line(colour = "grey93", linewidth = .35),
        legend.position = "right", legend.title = element_blank(),
        plot.title = element_text(face = "bold", size = 14))
