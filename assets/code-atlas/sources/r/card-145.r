library(ggplot2)
set.seed(161)
df <- data.frame(x = rnorm(120, 8, 1.8))
df$y <- 0.72 * df$x + rnorm(120, 0, 1.2)
ct <- cor.test(df$x, df$y)
ggplot(df, aes(x, y)) +
  geom_point(colour = "#3c6e9e", size = 1.7, alpha = .65) +
  geom_smooth(method = "lm", formula = y ~ x, fill = "#3c6e9e", alpha = .14, colour = "#3c6e9e") +
  annotate("text", x = min(df$x), y = max(df$y),
           label = sprintf("r = %.3f\nP %s", ct$estimate,
                           ifelse(ct$p.value < .001, "< 0.001",
                                  paste0("= ", signif(ct$p.value, 2)))),
           hjust = 0, vjust = 1, size = 3.5, colour = "grey25") +
  labs(x = "基因 A 表达 (log2)", y = "基因 B 表达 (log2)") +
  theme_classic()
