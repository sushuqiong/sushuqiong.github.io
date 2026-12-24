library(magrittr)
library(ggplot2); library(dplyr)
set.seed(163)
dfa <- expand.grid(Gene = c("CXCL8", "IL6", "STAT3"), N = 1:60) %>%
  mutate(x = rnorm(n(), 6, 1.6),
         y = x * rep(c(.7, -.5, .3), each = 60) + rnorm(n(), 0, 1.2))
ggplot(dfa, aes(x, y)) +
  geom_point(colour = "grey45", size = 1, alpha = .55) +
  geom_smooth(method = "lm", formula = y ~ x, colour = "#3c6e9e", fill = "#3c6e9e", alpha = .15) +
  facet_wrap(~ Gene, nrow = 1) +
  labs(x = "表达量", y = "指标") +
  theme_classic() +
  theme(strip.background = element_blank(), strip.text = element_text(face = "bold"))
