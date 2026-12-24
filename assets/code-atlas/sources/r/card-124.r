library(ggplot2)
df3 <- data.frame(Type = factor(c("CR", "PR", "SD", "PD"), levels = c("PD", "SD", "PR", "CR")),
                  N = c(18, 26, 9, 4))
ggplot(df3, aes("疗效", N, fill = Type)) +
  geom_col(width = .45, colour = "white", linewidth = .6) +
  geom_text(aes(label = paste0(N, " 例")), position = position_stack(vjust = .5),
            colour = "white", size = 3.2, fontface = "bold") +
  scale_fill_manual(values = c("#8f959b", "#c9a227", "#4f8a80", "#3c6e9e")) +
  labs(title = "一维柱状图（构成）", x = NULL, y = "例数") +
  theme_classic(base_size = 12) +
  theme(axis.text.x = element_blank(), axis.ticks.x = element_blank(),
        legend.position = "top", legend.title = element_blank())
