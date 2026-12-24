library(ggplot2)
set.seed(81)
df <- data.frame(
  Group = factor(rep(c("Responder", "Non-responder"), c(320, 220)),
                 levels = c("Responder", "Non-responder")),
  x = c(rnorm(320, 6.2, 1.05), rnorm(220, 4.6, 1.25)),
  y = c(rnorm(320, 7.4, 1.1), rnorm(220, 5.2, 1.35)))
ggplot(df, aes(x, y)) +
  geom_density_2d_filled(alpha = .85, bins = 9, show.legend = FALSE) +
  geom_density_2d(colour = "white", linewidth = .25, bins = 9) +
  geom_point(aes(colour = Group), size = .8, alpha = .55) +
  scale_fill_manual(values = colorRampPalette(
    c("#f5f9fc", "#dbe6f0", "#9dbfd8", "#3c6e9e", "#1f3f5f"))(9)) +
  scale_colour_manual(values = c("#c4713f", "#2f2f2f")) +
  labs(title = "两指标联合分布的二维密度图", x = "指标 X（log2）", y = "指标 Y（log2）") +
  theme_classic(base_size = 12) +
  theme(legend.position = c(.12, .88), legend.background = element_blank(),
        plot.title = element_text(face = "bold", size = 14))
