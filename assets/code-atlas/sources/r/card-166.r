library(magrittr)
library(ggplot2); library(dplyr)
set.seed(231)
df <- expand.grid(Group = c("A 型", "B 型", "C 型", "D 型"),
                  Sub = c("CR", "PR", "SD", "PD")) %>%
  mutate(N = round(runif(n(), 5, 40)))
ggplot(df, aes(Group, N, fill = Sub)) +
  geom_col(width = .6, colour = "white", linewidth = .3) +
  scale_fill_manual(values = c("#3c6e9e", "#4f8a80", "#c4713f", "#c9a227")) +
  labs(y = "例数") + theme_classic() +
  theme(legend.position = "top", legend.title = element_blank())
