library(ggplot2)
set.seed(31)
genes <- paste0("Gene", 1:10)
plot_data <- data.frame(
  gene = factor(genes, levels = rev(genes)),
  HR = exp(rnorm(10, .3, .35)),
  prognostic = sample(c("危险因素", "保护因素"), 10, TRUE, prob = c(.6, .4)))
plot_data$HR_lower <- plot_data$HR * exp(-runif(10, .15, .4))
plot_data$HR_upper <- plot_data$HR * exp(runif(10, .15, .4))
ggplot(plot_data, aes(HR, gene, color = prognostic)) +
  geom_point(size = 3) +
  geom_errorbarh(aes(xmin = HR_lower, xmax = HR_upper), height = .2) +
  geom_vline(xintercept = 1, linetype = "dashed") +
  scale_x_log10() +
  scale_color_manual(values = c("危险因素" = "#E41A1C", "保护因素" = "#377EB8")) +
  labs(x = "风险比 HR（对数刻度）", y = NULL, color = NULL) +
  theme_classic()
