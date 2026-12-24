library(ggplot2)
set.seed(7)
df <- data.frame(
  Group = rep(c("Normal", "Stage I", "Stage II", "Stage III"), each = 40),
  value = c(rnorm(40, 6, 1.2), rnorm(40, 7.6, 1.5), rnorm(40, 8.6, 1.8), rnorm(40, 10.2, 2.2)))
df$Group <- factor(df$Group, levels = c("Normal", "Stage I", "Stage II", "Stage III"))
ggplot(df, aes(Group, value, fill = Group)) +
  geom_boxplot(width = .55, outlier.shape = NA, alpha = .75, linewidth = .4) +
  geom_jitter(width = .12, size = .9, alpha = .45, colour = "grey20") +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80", "#8f959b")) +
  labs(title = "分组箱线图 + 原始散点", x = NULL, y = "表达量 (log2 TPM)") +
  theme_classic(base_size = 12) +
  theme(legend.position = "none")
