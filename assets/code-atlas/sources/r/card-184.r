library(ggplot2); library(dplyr)
set.seed(321)
n <- 800
d <- data.frame(x1 = rnorm(n), x2 = rnorm(n))
d$p <- plogis(-1 + .9 * d$x1 + .6 * d$x2)
d$y <- rbinom(n, 1, d$p)
nb <- function(p, y, pt) {
  tp <- mean(p >= pt & y == 1); fp <- mean(p >= pt & y == 0)
  tp - fp * pt / (1 - pt)
}
pt <- seq(.01, .6, .005)
curve <- data.frame(
  pt = rep(pt, 3),
  nb = c(sapply(pt, function(t) nb(d$p, d$y, t)),
         sapply(pt, function(t) nb(rep(1, n), d$y, t)),
         rep(0, length(pt))),
  Model = factor(rep(c("预测模型", "全部干预", "不干预"), each = length(pt)),
                 levels = c("预测模型", "全部干预", "不干预")))
ggplot(curve, aes(pt, nb, colour = Model)) +
  geom_line(linewidth = .9) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#8f959b")) +
  scale_x_continuous(labels = scales::percent, expand = c(.01, .01)) +
  coord_cartesian(ylim = c(-.05, max(curve$nb[curve$Model == "预测模型"]) * 1.08)) +
  labs(x = "阈值概率", y = "净获益") +
  theme_classic() + theme(legend.position = c(.72, .78), legend.title = element_blank())
