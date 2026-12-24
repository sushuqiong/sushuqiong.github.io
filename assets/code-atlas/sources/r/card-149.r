library(ggplot2)
df <- data.frame(
  Step = factor(c("初筛文献", "全文评估", "纳入分析", "数据完整", "最终建模"),
                levels = rev(c("初筛文献", "全文评估", "纳入分析", "数据完整", "最终建模"))),
  N = c(1240, 486, 212, 168, 132))
ggplot(df, aes(N, Step)) +
  geom_col(aes(fill = Step), width = .72, colour = "white") +
  geom_text(aes(label = paste0(N, " (", round(N / max(N) * 100), "%)")),
            hjust = -.08, size = 3.5, colour = "grey20") +
  scale_fill_manual(values = c("#1f4e79", "#3c6e9e", "#6b93b5", "#9dbfd8", "#cfe0ec")) +
  scale_x_continuous(expand = expansion(mult = c(0, .22)), labels = scales::comma) +
  labs(x = "文献数量", y = NULL) +
  theme_classic() + theme(legend.position = "none")
