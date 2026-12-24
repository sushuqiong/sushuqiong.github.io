library(ggplot2)
set.seed(9)
t <- sort(sample(1:24, 30, replace = TRUE))
s <- 1 - cumsum(rep(1 / 32, 30))          # 每例事件后生存比例下降
df <- data.frame(time = c(0, t), surv = c(1, s))
ggplot(df, aes(time, surv)) +
  geom_step(colour = "#3c6e9e", linewidth = .9) +
  geom_point(size = 1.4, colour = "#3c6e9e") +
  scale_y_continuous(limits = c(0, 1.02), labels = scales::percent) +
  labs(title = "阶梯图（累积无事件比例）", x = "随访时间 (月)", y = "比例") +
  theme_classic(base_size = 12)
