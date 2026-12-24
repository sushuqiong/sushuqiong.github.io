set.seed(286)
library(ggplot2)
df <- data.frame(g = rep(c("BRCA1", "TP53"), each = 50),
                 x = rnorm(100), y = rnorm(100))
ggplot(df, aes(x, y)) +
  geom_point(alpha = .5, colour = "#3c6e9e") +
  facet_wrap(~ g, labeller = label_bquote(italic(.(g)))) +
  theme_classic() +
  theme(strip.background = element_rect(fill = "#eef4f8", colour = NA),
        strip.text = element_text(face = "bold", size = 11))
