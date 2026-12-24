library(ggplot2)
set.seed(41)
n <- 3000
volcano_data <- data.frame(log2_fc = rnorm(n, 0, 1.1))
volcano_data$p <- runif(n)
volcano_data$neg_log10_p <- -log10(volcano_data$p)
ggplot(volcano_data, aes(log2_fc, neg_log10_p)) +
  geom_point(aes(color = log2_fc, size = neg_log10_p), alpha = .7) +
  geom_vline(xintercept = c(-1, 1), linetype = "dotdash") +
  geom_hline(yintercept = -log10(.05), linetype = "dotdash") +
  scale_color_gradient2(low = "#2B6CB0", mid = "grey85", high = "#C53030") +
  scale_size_continuous(range = c(.4, 3.2)) +
  labs(x = "log2 Fold Change", y = "-log10(P)",
       color = "log2FC", size = "-log10P") +
  theme_classic()
