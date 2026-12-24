library(magrittr)
library(ggplot2); library(dplyr)
set.seed(311)
n <- 600
d <- data.frame(age = rnorm(n, 63, 9), stage = sample(1:3, n, TRUE))
lp <- -4.5 + .04 * d$age + .7 * d$stage
d$p <- plogis(lp + rnorm(n, 0, .45))
d$y <- rbinom(n, 1, d$p)
cal <- d %>%
  mutate(bin = ntile(p, 8)) %>%
  group_by(bin) %>%
  summarise(pred = mean(p), obs = mean(y), n = n(), .groups = "drop") %>%
  mutate(se = sqrt(obs * (1 - obs) / n),
         lo = pmax(obs - 1.96 * se, 0), hi = pmin(obs + 1.96 * se, 1))
ggplot(cal, aes(pred, obs)) +
  geom_abline(slope = 1, intercept = 0, colour = "grey55", linetype = "22") +
  geom_errorbar(aes(ymin = lo, ymax = hi), width = .012, colour = "#c4713f") +
  geom_line(colour = "#3c6e9e", linewidth = .8) +
  geom_point(shape = 21, size = 3, fill = "#3c6e9e", colour = "white", stroke = .9) +
  scale_x_continuous(labels = scales::percent, limits = c(0, 1)) +
  scale_y_continuous(labels = scales::percent, limits = c(0, 1)) +
  labs(x = "预测概率", y = "实际观测比例") +
  theme_classic()
