library(magrittr)
library(ggplot2); library(dplyr)
set.seed(262)
dg <- data.frame(Group = rep(c("A vs C", "B vs C"), each = 800)) %>%
  mutate(logFC = rnorm(n(), ifelse(Group == "A vs C", .3, -.2), 1.2),
         neglog = runif(n(), 0, 9),
         reg = ifelse(logFC > 1 & neglog > 1.3, "上调",
                      ifelse(logFC < -1 & neglog > 1.3, "下调", "不显著")))
ggplot(dg, aes(logFC, neglog, colour = reg)) +
  geom_point(size = .6, alpha = .55) +
  facet_wrap(~ Group, nrow = 1) +
  geom_vline(xintercept = c(-1, 1), linetype = "22", colour = "grey55") +
  geom_hline(yintercept = 1.3, linetype = "22", colour = "grey55") +
  scale_colour_manual(values = c("上调" = "#c4713f", "下调" = "#3c6e9e", "不显著" = "grey82")) +
  labs(x = expression(log[2]~"FC"), y = expression(-log[10]~"P")) +
  theme_classic() + theme(strip.background = element_blank(),
                          legend.position = "top", legend.title = element_blank())
