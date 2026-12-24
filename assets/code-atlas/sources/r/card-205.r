library(ggplot2); library(dplyr)
set.seed(571)
n <- 30
beta_x <- rnorm(n, .35, .12); se_y <- runif(n, .03, .07)
beta_y <- 0.45 * beta_x + rnorm(n, 0, .05)
mr <- data.frame(beta_x = beta_x, beta_y = beta_y, se_y = se_y)
w <- 1 / mr$se_y^2
ivw_b <- sum(w * mr$beta_y * mr$beta_x) / sum(w * mr$beta_x^2)
ggplot(mr, aes(beta_y / beta_x, 1 / (se_y / abs(beta_x)))) +
  geom_vline(xintercept = ivw_b, colour = "#c4713f", linewidth = .7) +
  geom_point(size = 2.4, colour = "#3c6e9e", fill = "white", shape = 21, stroke = .8) +
  labs(x = "因果效应估计 (β)", y = "精度 1/SE") +
  theme_classic()
