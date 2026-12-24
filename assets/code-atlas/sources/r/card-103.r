library(ggplot2)
set.seed(7)
df <- data.frame(
  Group = rep(c("Normal", "Stage I", "Stage II", "Stage III"), each = 40),
  value = c(rnorm(40, 6, 1.2), rnorm(40, 7.6, 1.5), rnorm(40, 8.6, 1.8), rnorm(40, 10.2, 2.2)))
df$Group <- factor(df$Group, levels = c("Normal", "Stage I", "Stage II", "Stage III"))
ggplot(df, aes(Group, value, fill = Group)) +
  geom_violin(width = .8, alpha = .55, linewidth = .35, trim = FALSE) +
  geom_boxplot(width = .12, outlier.shape = NA, fill = "white", linewidth = .35) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80", "#8f959b")) +
  labs(title = "箱/琴图叠加", x = NULL, y = "表达量 (log2 TPM)") +
  theme_classic(base_size = 12) +
  theme(legend.position = "none")
