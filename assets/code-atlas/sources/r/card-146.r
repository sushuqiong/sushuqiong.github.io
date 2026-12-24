library(magrittr)
library(ggplot2); library(dplyr)
set.seed(162)
dg <- expand.grid(rep = 1:45, Group = c("低风险", "高风险")) %>%
  mutate(x = rnorm(n(), ifelse(Group == "低风险", 7, 9), 1.5),
         y = ifelse(Group == "低风险", .85, .45) * x + rnorm(n(), 0, 1.1))
ggplot(dg, aes(x, y, colour = Group)) +
  geom_point(size = 1.5, alpha = .65) +
  geom_smooth(method = "lm", formula = y ~ x, se = TRUE, alpha = .12) +
  scale_colour_manual(values = c("#c4713f", "#4f8a80")) +
  labs(x = "风险评分", y = "免疫浸润评分") +
  theme_classic() + theme(legend.position = "top", legend.title = element_blank())
