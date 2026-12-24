library(ggplot2)
set.seed(3)
n <- 28
wide <- data.frame(id = factor(paste0("P", 1:n)), pre = rnorm(n, 60, 9))
wide$post <- wide$pre + rnorm(n, 8, 6)
ggplot(wide, aes(y = reorder(id, pre))) +
  geom_segment(aes(x = pre, xend = post, yend = id), colour = "grey75", linewidth = 1.1) +
  geom_point(aes(x = pre), colour = "#3c6e9e", size = 1.8) +
  geom_point(aes(x = post), colour = "#c4713f", size = 1.8) +
  labs(title = "哑铃图（治疗前后对比）", x = "收缩压 (mmHg)", y = NULL) +
  theme_classic(base_size = 12) +
  theme(axis.text.y = element_text(size = 5.5))
