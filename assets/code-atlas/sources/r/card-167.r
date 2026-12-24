library(magrittr)
library(ggplot2); library(dplyr)
set.seed(231)
df2 <- expand.grid(Group = c("A 型", "B 型", "C 型"), Sub = c("上调", "下调", "无变化")) %>%
  mutate(N = round(runif(n(), 20, 120)),
         y = ifelse(Sub == "下调", -N, N))
ggplot(df2, aes(Group, y, fill = Sub)) +
  geom_col(width = .6, colour = "white", linewidth = .3) +
  geom_hline(yintercept = 0, colour = "grey35") +
  scale_fill_manual(values = c("上调" = "#c4713f", "下调" = "#3c6e9e", "无变化" = "#c9d6df")) +
  scale_y_continuous(labels = abs) +
  labs(y = "基因数") + theme_classic() +
  theme(legend.position = "top", legend.title = element_blank())
