library(ggplot2)
set.seed(41)
df <- data.frame(value = c(rnorm(200, 6, 1.2), rnorm(200, 8, 1.6), rgamma(200, 6, .9)),
                 Group = rep(c("A 组", "B 组", "C 组"), each = 200))
ggplot(df, aes(value, fill = Group, colour = Group)) +
  geom_density(alpha = .28, linewidth = .7) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  labs(title = "多组核密度曲线", x = "表达量 (log2)", y = "密度") +
  theme_classic(base_size = 12) +
  theme(legend.position = "top", legend.title = element_blank())
