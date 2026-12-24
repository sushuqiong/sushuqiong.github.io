library(ggplot2)
set.seed(18)
df <- data.frame(
  group = rep(c("A 组", "B 组"), each = 400),
  value = c(rnorm(400, 10, 2), rnorm(400, 12, 2.4)))
ggplot(df, aes(value, fill = group)) +
  geom_histogram(alpha = .5, position = "identity",
                 bins = 40, colour = "white") +
  scale_fill_manual(values = c("#4DBBD5", "#E64B35")) +
  labs(x = "指标值", y = "频数", fill = NULL) +
  theme_classic()
