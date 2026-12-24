library(magrittr)
library(ggplot2)
library(dplyr)
df <- data.frame(Gene = c("CXCL8", "IL6", "STAT3", "MMP9", "VEGFA", "TNF", "JUN", "FOS",
                          "MYC", "CCND1", "EGFR", "AKT1"),
                 Score = c(9.4, 8.7, 7.9, 7.2, 6.6, 5.8, 4.9, 4.1, 3.2, 2.4, 1.6, 0.8))
df %>% mutate(Gene = factor(Gene, levels = rev(Gene))) %>%
  ggplot(aes(Score, Gene)) +
  geom_segment(aes(x = 0, xend = Score, y = Gene, yend = Gene), colour = "grey78", linewidth = .5) +
  geom_point(aes(colour = Score), size = 3) +
  scale_colour_gradient(low = "#a8c4dc", high = "#1f4e79") +
  scale_x_continuous(expand = expansion(mult = c(0, .08))) +
  labs(title = "排序棒棒糖图", x = "富集得分", y = NULL) +
  theme_classic(base_size = 12) +
  theme(legend.position = "none")
