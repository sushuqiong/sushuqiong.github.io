library(ggplot2)
df <- data.frame(
  Variable = c("年龄 ≥ 60 岁", "男性", "III–IV 期", "淋巴结转移", "分化程度低", "EGFR 突变", "PD-L1 ≥ 50%"),
  HR = c(1.62, 1.18, 2.35, 1.94, 1.45, 0.72, 1.28),
  lo = c(1.12, 0.86, 1.58, 1.32, 1.02, 0.51, 0.92),
  hi = c(2.34, 1.62, 3.49, 2.85, 2.06, 1.01, 1.78),
  P  = c(.011, .312, "< .001", "< .001", .038, .045, .142))
df$sig <- ifelse(df$P == "< .001" | suppressWarnings(as.numeric(df$P)) < .05, "显著", "不显著")
df$Variable <- factor(df$Variable, levels = rev(df$Variable))
df$lab <- sprintf("%.2f (%.2f–%.2f)", df$HR, df$lo, df$hi)
ggplot(df, aes(HR, Variable)) +
  geom_vline(xintercept = 1, linetype = "22", colour = "grey55") +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = .16, colour = "grey35", orientation = "y") +
  geom_point(aes(fill = sig), shape = 22, size = 3.2, colour = "grey20") +
  geom_text(aes(x = 4.0, label = lab), hjust = 0, size = 3.1) +
  geom_text(aes(x = 4.9, label = paste0("P ", P)), hjust = 0, size = 3.1, colour = "grey35") +
  scale_x_continuous(trans = "log", breaks = c(.5, 1, 2, 4)) +
  scale_fill_manual(values = c("显著" = "#c4713f", "不显著" = "#8f959b")) +
  labs(x = "风险比 HR (95% CI)", y = NULL) +
  theme_classic() + theme(legend.position = "none")
