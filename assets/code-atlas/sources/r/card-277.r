library(ggplot2); library(ggtext)
df <- data.frame(x = 1:5, y = c(2.1, 3.4, 2.8, 4.2, 3.9),
                 g = c("A", "A", "B", "B", "B"))
ggplot(df, aes(x, y, colour = g)) +
  geom_point(size = 3) +
  labs(title = "**加粗标题** 与 <span style='color:#c4713f'>橙色关键词</span>",
       subtitle = "表达量单位 log<sub>2</sub>(TPM+1)",
       caption = "*P* < 0.05") +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f")) +
  theme_classic() +
  theme(plot.title = element_markdown(),
        plot.subtitle = element_markdown(),
        plot.caption = element_markdown())
