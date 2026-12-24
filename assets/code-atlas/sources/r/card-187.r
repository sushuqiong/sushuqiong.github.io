library(ggplot2); library(dplyr); library(splines)
set.seed(341)
n <- 900
d <- data.frame(bmi = rnorm(n, 24, 4))
d$lp <- -3 + .18 * (d$bmi - 24) - .018 * (d$bmi - 24)^2
d$y <- rbinom(n, 1, plogis(d$lp))
ref <- 22
m <- glm(y ~ splines::ns(bmi, df = 4), data = d, family = binomial)
grid <- data.frame(bmi = seq(15, 37, .2))
pr <- predict(m, newdata = grid, type = "link", se.fit = TRUE)
lp_ref <- predict(m, newdata = data.frame(bmi = ref), type = "link")
grid$or <- exp(pr$fit - lp_ref)
grid$lo <- exp(pr$fit - lp_ref - 1.96 * pr$se.fit)
grid$hi <- exp(pr$fit - lp_ref + 1.96 * pr$se.fit)
ggplot(grid, aes(bmi, or)) +
  geom_hline(yintercept = 1, linetype = "22", colour = "grey55") +
  geom_ribbon(aes(ymin = lo, ymax = hi), fill = "#3c6e9e", alpha = .16) +
  geom_line(colour = "#3c6e9e", linewidth = .95) +
  geom_vline(xintercept = ref, linetype = "12", colour = "#c4713f") +
  scale_y_log10(breaks = c(.25, .5, 1, 2, 4, 8)) +
  labs(x = "BMI (kg/m2)", y = "OR (95% CI)") +
  theme_classic()
