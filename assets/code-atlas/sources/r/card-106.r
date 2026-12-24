library(ggplot2)
set.seed(3)
n <- 28
wide <- data.frame(id = factor(paste0("P", 1:n)), pre = rnorm(n, 60, 9))
wide$post <- wide$pre + rnorm(n, 8, 6)
long <- data.frame(id = rep(wide$id, 2), time = rep(c("治疗前", "治疗后"), each = n),
                   value = c(wide$pre, wide$post))
long$time <- factor(long$time, levels = c("治疗前", "治疗后"))
ggplot(long, aes(time, value, group = id)) +
  geom_line(colour = "grey65", linewidth = .35, alpha = .8) +
  geom_point(aes(colour = time), size = 2) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f")) +
  labs(title = "配对连线图", x = NULL, y = "收缩压 (mmHg)") +
  theme_classic(base_size = 12) +
  theme(legend.position = "none")
