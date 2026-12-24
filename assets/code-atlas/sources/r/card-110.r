library(magrittr)
library(ggplot2)
library(dplyr)
df2 <- data.frame(Term = c("Apoptosis", "Cell cycle", "EMT", "Immune", "Metabolism", "Angiogenesis"),
                  NES = c(2.3, 1.8, -1.5, -2.6, -1.1, 1.2))
df2 %>% mutate(Term = factor(Term, levels = Term[order(NES)])) %>%
  ggplot(aes(NES, Term)) +
  geom_segment(aes(x = 0, xend = NES, y = Term, yend = Term), colour = "grey80", linewidth = .5) +
  geom_point(aes(colour = NES > 0), size = 3.2) +
  scale_colour_manual(values = c("#c4713f", "#3c6e9e")) +
  geom_vline(xintercept = 0, colour = "grey35", linewidth = .35) +
  labs(title = "分裂棒棒糖图", x = "NES", y = NULL) +
  theme_classic(base_size = 12) +
  theme(legend.position = "none")
