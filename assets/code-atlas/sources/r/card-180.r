library(ggplot2); library(dplyr)
roc_df <- function(score, label) {
  o <- order(score, decreasing = TRUE)
  tp <- cumsum(label[o] == 1); fp <- cumsum(label[o] == 0)
  data.frame(FPR = c(0, fp / sum(label == 0)), TPR = c(0, tp / sum(label == 1)))
}
auc_calc <- function(r) sum(diff(r$FPR) * (head(r$TPR, -1) + tail(r$TPR, -1)) / 2)
set.seed(291)
n <- 400
d <- data.frame(y = rbinom(n, 1, .45))
d$m1 <- rnorm(n) + d$y * 1.1; d$m2 <- rnorm(n) + d$y * .7
d$m3 <- 0.6 * d$m1 + 0.5 * d$m2 + rnorm(n, 0, .6)
roc_all <- rbind(
  mutate(roc_df(d$m1, d$y), Model = sprintf("指标 A (AUC = %.3f)", auc_calc(roc_df(d$m1, d$y)))),
  mutate(roc_df(d$m2, d$y), Model = sprintf("指标 B (AUC = %.3f)", auc_calc(roc_df(d$m2, d$y)))),
  mutate(roc_df(d$m3, d$y), Model = sprintf("联合模型 (AUC = %.3f)", auc_calc(roc_df(d$m3, d$y)))))
ggplot(roc_all, aes(FPR, TPR, colour = Model)) +
  geom_abline(slope = 1, intercept = 0, colour = "grey70", linetype = "22") +
  geom_step(linewidth = .85) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  labs(x = "1 - 特异度", y = "灵敏度") +
  theme_classic() + theme(legend.position = c(.62, .18), legend.title = element_blank())
