library(mgcv); library(ggplot2)
set.seed(47)
n <- 500
d <- data.frame(x = runif(n, 0, 10))
d$y <- sin(d$x * 2) + rnorm(n, 0, .3)
fit <- gam(y ~ s(x, k = 10), data = d)
summary(fit)                             # edf > 1 说明非线性
grid <- data.frame(x = seq(0, 10, .05))
grid$pred <- predict(fit, grid)
ggplot(d, aes(x, y)) +
  geom_point(alpha = .3, colour = "grey50") +
  geom_line(data = grid, aes(x, pred), colour = "#c4713f", linewidth = 1) +
  labs(x = "x", y = "y") +
  theme_classic(base_size = 12)
