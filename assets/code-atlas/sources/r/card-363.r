library(magrittr)
library(ggplot2); library(dplyr); library(tidyr)
dims <- c("专业性", "易用性", "内容质量", "互动性", "更新频率")
df <- data.frame(dim = factor(dims, levels = dims),
                 A = c(4.2, 3.8, 4.5, 3.2, 3.9),
                 B = c(3.6, 4.1, 3.8, 4.0, 3.1))
long <- df %>%
  pivot_longer(A:B, names_to = "group", values_to = "score") %>%
  mutate(group = recode(group, A = "用户 A", B = "用户 B"))
# 补首行让多边形闭合
closed <- long %>%
  group_by(group) %>%
  slice(1) %>%
  mutate(dim = factor(dims[1], levels = dims))
plot_df <- bind_rows(long, closed)
ggplot(plot_df, aes(dim, score, group = group, colour = group, fill = group)) +
  geom_polygon(alpha = .15) +
  geom_point(size = 2.5) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f")) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f")) +
  coord_polar() + ylim(0, 5) +
  theme_minimal() + theme(legend.title = element_blank())
