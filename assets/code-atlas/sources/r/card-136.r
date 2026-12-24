library(ggplot2)
set.seed(92)
z <- data.frame(Study = factor(paste0("Study ", 12:1)),
                Z = c(3.4, 2.9, 2.2, 1.8, 1.2, .9, .4, .1, -.5, -1.1, -1.9, -2.6))
z$CIlo <- z$Z - runif(12, .4, 1.1); z$CIhi <- z$Z + runif(12, .4, 1.1)
ggplot(z, aes(Z, Study)) +
  geom_vline(xintercept = 0, colour = "grey45", linewidth = .4, linetype = "22") +
  geom_errorbar(aes(xmin = CIlo, xmax = CIhi), orientation = "y",
                width = .18, colour = "grey55", linewidth = .4) +
  geom_point(aes(colour = Z > 0), size = 2.4) +
  scale_colour_manual(values = c("#4f8a80", "#c4713f")) +
  labs(title = "Z-score 点图", x = "Z 值 (95% CI)", y = NULL) +
  theme_classic(base_size = 12) +
  theme(legend.position = "none", axis.text.y = element_text(size = 8))
