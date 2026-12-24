library(magrittr)
library(ggplot2); library(dplyr)
set.seed(23)
n <- 12
meta_d <- data.frame(
  Study = paste0("Study", 1:12, " (", 2013:2024, ")"),
  logHR = rnorm(n, 0.32, 0.28),
  SE = runif(n, 0.08, 0.3)) %>%
  mutate(lwr = logHR - 1.96 * SE, upr = logHR + 1.96 * SE,
         weight = 1 / SE^2, weight = weight / sum(weight) * 100)
# 随机效应合并（DerSimonian-Laird）
w <- 1 / meta_d$SE^2
q <- sum(w * (meta_d$logHR - weighted.mean(meta_d$logHR, w))^2)
tau2 <- max(0, (q - (n - 1)) / (sum(w) - sum(w^2) / sum(w)))
wr <- 1 / (meta_d$SE^2 + tau2)
pooled <- weighted.mean(meta_d$logHR, wr); pooled_se <- sqrt(1 / sum(wr))
d_all <- bind_rows(meta_d, data.frame(Study = "随机效应合并 (DL)", logHR = pooled,
                                      lwr = pooled - 1.96 * pooled_se,
                                      upr = pooled + 1.96 * pooled_se, weight = 100)) %>%
  mutate(Study = factor(Study, levels = rev(Study)),
         is_pool = Study == "随机效应合并 (DL)")
ggplot(d_all, aes(y = Study)) +
  geom_vline(xintercept = 0, linetype = 2, colour = "grey45") +
  geom_errorbar(data = filter(d_all, !is_pool), aes(xmin = lwr, xmax = upr),
                width = 0, colour = "grey40") +
  geom_point(data = filter(d_all, !is_pool), aes(x = logHR, size = weight),
             shape = 15, colour = "#3c6e9e") +
  geom_polygon(data = data.frame(
      x = c(pooled - 1.96 * pooled_se, pooled, pooled + 1.96 * pooled_se, pooled),
      y = c(1, 1.33, 1, .67)),
    aes(x, y), fill = "#c4713f") +
  scale_size_continuous(range = c(1.8, 5.5), guide = "none") +
  labs(x = "logHR（对数尺度）", y = NULL) + theme_classic()
