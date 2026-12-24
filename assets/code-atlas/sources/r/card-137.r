library(ggplot2)
set.seed(101)
df <- data.frame(dose = runif(90, 0, 10))
df$resp <- 12 + 3.2 * df$dose - .28 * df$dose^2 + rnorm(90, 0, 2.2)
fit <- lm(resp ~ poly(dose, 2, raw = TRUE), data = df)
grid <- data.frame(dose = seq(0, 10, .1))
pr <- predict(fit, newdata = grid, interval = "confidence")
grid <- cbind(grid, as.data.frame(pr))
ggplot(df, aes(dose, resp)) +
  geom_point(colour = "grey35", size = 1.6, alpha = .7) +
  geom_ribbon(data = grid, aes(x = dose, ymin = lwr, ymax = upr),
              fill = "#3c6e9e", alpha = .18, inherit.aes = FALSE) +
  geom_line(data = grid, aes(x = dose, y = fit), colour = "#3c6e9e",
            linewidth = 1, inherit.aes = FALSE) +
  geom_smooth(method = "loess", se = FALSE, colour = "#c4713f",
              linewidth = .8, linetype = "22", formula = y ~ x) +
  annotate("text", x = 1.2, y = max(df$resp) * .95, hjust = 0, size = 3.6, colour = "grey25",
           label = paste0("二次拟合：R² = ", round(summary(fit)$r.squared, 3))) +
  labs(title = "剂量-反应关系的曲线拟合", x = "剂量 (mg/kg)", y = "响应值") +
  theme_classic(base_size = 12) +
  theme(plot.title = element_text(face = "bold", size = 14))
