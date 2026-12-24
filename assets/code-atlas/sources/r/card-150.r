library(ggplot2)
df <- data.frame(
  Item = factor(paste0("通路 ", 1:12), levels = rev(paste0("通路 ", 1:12))),
  Value = c(92, 85, 78, 71, 66, 58, 52, 45, 39, 31, 24, 16),
  Sig = rep(c("P < 0.001", "P < 0.01", "P < 0.05"), 4))
ggplot(df, aes(y = Item)) +
  geom_segment(aes(x = 0, xend = Value, yend = Item, colour = Sig),
               linewidth = 2.4, alpha = .28, lineend = "round") +
  geom_segment(aes(x = Value * .55, xend = Value, yend = Item, colour = Sig),
               linewidth = 2.4, lineend = "round") +
  geom_point(aes(x = Value, colour = Sig), size = 4.2) +
  geom_text(aes(x = Value, label = Value), hjust = -.55, size = 3.2, colour = "grey25") +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  scale_x_continuous(expand = expansion(mult = c(0, .12))) +
  labs(x = "富集得分", y = NULL) +
  theme_classic() + theme(legend.position = "top", legend.title = element_blank())
