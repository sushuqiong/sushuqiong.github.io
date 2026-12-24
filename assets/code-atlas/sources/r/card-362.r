library(magrittr)
library(dplyr); library(ggplot2); library(scales)
set.seed(77)
n <- 300
opts <- c("文献", "课程", "公众号", "同行交流", "视频教程")
df <- as.data.frame(lapply(opts, function(o) rbinom(n, 1, runif(1, .2, .6))))
names(df) <- opts
# 各选项选择率（多重响应）
colMeans(df) %>% sort(decreasing = TRUE)
dd <- data.frame(opt = opts, rate = colMeans(df))
ggplot(dd, aes(rate, reorder(opt, rate))) +
  geom_col(fill = "#3c6e9e", width = .6) +
  scale_x_continuous(labels = percent) +
  labs(x = "选择率", y = NULL) +
  theme_classic()
