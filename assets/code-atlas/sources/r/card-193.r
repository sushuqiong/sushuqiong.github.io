library(ggplot2); library(dplyr)
set.seed(23)
n <- 12
meta_d <- data.frame(logHR = rnorm(n, 0.32, 0.28), SE = runif(n, 0.08, 0.3))
pooled <- weighted.mean(meta_d$logHR, 1 / meta_d$SE^2)
se_grid <- seq(0.001, max(meta_d$SE) * 1.15, length.out = 120)
funnel <- bind_rows(
  data.frame(SE = se_grid, logHR = pooled - 1.96 * se_grid),
  data.frame(SE = rev(se_grid), logHR = pooled + 1.96 * se_grid))
ggplot(meta_d, aes(logHR, SE)) +
  geom_polygon(data = funnel, aes(logHR, SE), fill = "grey93", colour = NA) +
  geom_vline(xintercept = pooled, linetype = 2, colour = "grey45") +
  geom_vline(xintercept = 0, colour = "grey82", linewidth = .4) +
  geom_point(shape = 21, size = 2.6, fill = "#3c6e9e", colour = "grey20") +
  scale_y_reverse(expand = expansion(mult = c(.02, .1))) +
  labs(x = "logHR", y = "标准误 SE") + theme_classic()
