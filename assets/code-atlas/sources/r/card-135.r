library(magrittr)
library(ggplot2)
library(dplyr)
set.seed(91)
v <- rnorm(180, 10, 2)
pp <- data.frame(v = sort(v)) %>%
  mutate(Femp = (row_number() - .5) / n(), Ftheo = pnorm(v, mean(v), sd(v)))
ggplot(pp, aes(Ftheo, Femp)) +
  geom_abline(slope = 1, intercept = 0, colour = "#c4713f", linetype = "22", linewidth = .6) +
  geom_point(colour = "#3c6e9e", size = 1.3, alpha = .75) +
  labs(title = "PP 图", x = "理论累积概率", y = "经验累积概率") +
  theme_classic(base_size = 12)
