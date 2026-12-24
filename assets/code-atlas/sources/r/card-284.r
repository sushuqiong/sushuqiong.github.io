library(magrittr)
library(ggplot2); library(dplyr)
set.seed(37)
df <- data.frame(id = factor(1:30),
                 change = sort(rnorm(30, -15, 28), decreasing = TRUE)) %>%
  mutate(resp = case_when(change <= -30 ~ "PR", change >= 20 ~ "PD", TRUE ~ "SD"),
         id = factor(id, levels = id))
ggplot(df, aes(id, change, fill = resp)) +
  geom_col(width = .7) +
  geom_hline(yintercept = c(-30, 20), linetype = "22", colour = "grey45") +
  scale_fill_manual(values = c("PR" = "#4f8a80", "SD" = "#c9a227", "PD" = "#c4713f")) +
  labs(y = "肿瘤缩小 (%)", x = NULL) +
  theme_classic() + theme(axis.text.x = element_blank(),
                          axis.ticks.x = element_blank(),
                          legend.position = "top", legend.title = element_blank())
