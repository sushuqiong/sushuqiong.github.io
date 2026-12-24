library(ggplot2); library(dplyr)
set.seed(571)
n <- 30
beta_x <- rnorm(n, .35, .12); se_x <- runif(n, .03, .07)
beta_y <- 0.45 * beta_x + rnorm(n, 0, .05); se_y <- runif(n, .03, .07)
mr <- data.frame(SNP = paste0("rs", 100000 + 1:n), beta_x, se_x, beta_y, se_y)
w <- 1 / mr$se_y^2
ivw_b <- sum(w * mr$beta_y * mr$beta_x) / sum(w * mr$beta_x^2)
ivw_se <- sqrt(1 / sum(w * mr$beta_x^2))
eg <- lm(beta_y ~ beta_x, data = mr, weights = w)
est <- data.frame(method = c("IVW", "MR-Egger"),
                  b = c(ivw_b, coef(eg)[2]))
ggplot(mr, aes(beta_x, beta_y)) +
  geom_errorbar(aes(ymin = beta_y - 1.96 * se_y, ymax = beta_y + 1.96 * se_y),
                width = 0, colour = "grey75", linewidth = .35) +
  geom_errorbar(aes(xmin = beta_x - 1.96 * se_x, xmax = beta_x + 1.96 * se_x),
                width = 0, colour = "grey75", linewidth = .35, orientation = "y") +
  geom_point(size = 2.6, colour = "#3c6e9e", fill = "white", shape = 21, stroke = .8) +
  geom_abline(data = est, aes(slope = b, intercept = 0, colour = method), linewidth = .85) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f"), name = NULL) +
  labs(x = "SNP → 暴露 效应 (βx)", y = "SNP → 结局 效应 (βy)") +
  theme_classic() + theme(legend.position = c(.84, .22))
