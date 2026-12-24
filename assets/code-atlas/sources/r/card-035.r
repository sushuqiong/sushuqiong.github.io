library(magrittr)
library(dplyr); library(ggplot2)
set.seed(35)
n <- 500
pred <- runif(n)
event <- rbinom(n, 1, plogis(qlogis(pred) * .8))
cal_df <- data.frame(pred, event) %>%
  mutate(bin = ntile(pred, 10)) %>%
  group_by(bin) %>%
  summarise(pred_mean = mean(pred), obs = mean(event), .groups = "drop")
ggplot(cal_df, aes(pred_mean, obs)) +
  geom_abline(linetype = "dashed", colour = "grey45") +
  geom_line(linewidth = 1.1, colour = "#3c6e9e") +
  geom_point(size = 2.6, colour = "#3c6e9e") +
  coord_equal(xlim = c(0, 1), ylim = c(0, 1)) +
  labs(x = "预测概率", y = "实际发生率") +
  theme_classic()
