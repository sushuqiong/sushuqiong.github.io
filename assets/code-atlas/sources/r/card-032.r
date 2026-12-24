library(ggplot2)
set.seed(32)
genes <- paste0("G", 1:8)
fp_data <- data.frame(gene = factor(genes, levels = rev(genes)),
                      HR = exp(rnorm(8, 0, .4)))
fp_data$HR_lower <- fp_data$HR * .7
fp_data$HR_upper <- fp_data$HR * 1.4
fp_data$lab <- sprintf("%.2f (%.2f-%.2f)",
                       fp_data$HR, fp_data$HR_lower, fp_data$HR_upper)
ggplot(fp_data, aes(HR, gene)) +
  geom_vline(xintercept = 1, linetype = "dashed", colour = "grey50") +
  geom_point(size = 2.6, colour = "#3c6e9e") +
  geom_errorbarh(aes(xmin = HR_lower, xmax = HR_upper),
                 height = .18, colour = "#3c6e9e") +
  geom_text(aes(x = max(HR_upper) * 1.15, label = lab),
            hjust = 0, size = 3.2) +
  scale_x_log10() +
  labs(x = "HR (95% CI)", y = NULL) +
  theme_classic()
