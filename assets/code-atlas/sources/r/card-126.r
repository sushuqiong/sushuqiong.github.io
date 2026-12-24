library(ggplot2)
set.seed(41)
df <- data.frame(value = c(rnorm(200, 6, 1.2), rnorm(200, 8, 1.6), rgamma(200, 6, .9)),
                 Group = rep(c("A 组", "B 组", "C 组"), each = 200))
ggplot(df, aes(value, colour = Group)) +
  stat_ecdf(linewidth = .8) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  scale_y_continuous(labels = scales::percent) +
  labs(title = "累积分布图 (ECDF)", x = "表达量 (log2)", y = "累积比例") +
  theme_classic(base_size = 12) +
  theme(legend.position = "top", legend.title = element_blank())
