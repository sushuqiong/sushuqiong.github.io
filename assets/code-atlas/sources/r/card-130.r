library(magrittr)
library(ggplot2)
library(dplyr)
set.seed(52)
lg <- expand.grid(Month = 1:12, Group = c("A 组", "B 组", "C 组")) %>%
  mutate(v = 20 + as.numeric(Group) * 6 + Month * c(.8, .4, 1.1) + rnorm(n(), 0, 1.2),
         se = runif(n(), .5, 1.4))
ggplot(lg, aes(Month, v, colour = Group, fill = Group)) +
  geom_ribbon(aes(ymin = v - se, ymax = v + se), alpha = .15, colour = NA) +
  geom_line(linewidth = .85) +
  geom_point(size = 1.5) +
  scale_colour_manual(values = c("#3c6e9e", "#4f8a80", "#c4713f")) +
  scale_fill_manual(values = c("#3c6e9e", "#4f8a80", "#c4713f")) +
  scale_x_continuous(breaks = seq(1, 12, 2)) +
  labs(title = "分组线图（均值 ± SE）", x = "月份", y = "评分") +
  theme_classic(base_size = 12) +
  theme(legend.position = "right", legend.title = element_blank())
