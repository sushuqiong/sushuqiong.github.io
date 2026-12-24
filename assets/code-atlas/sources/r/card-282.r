set.seed(282)
library(ggplot2); library(ggsci)
df <- data.frame(x = rep(1:4, 3),
                 y = runif(12, 1, 10),
                 g = rep(c("A", "B", "C"), each = 4))
ggplot(df, aes(factor(x), y, fill = g)) +
  geom_col(position = "dodge", width = .7) +
  scale_fill_npg() +        # Nature
  # scale_fill_lancet()     # Lancet
  # scale_fill_jama()       # JAMA
  # scale_fill_aaas()       # Science
  theme_classic()
