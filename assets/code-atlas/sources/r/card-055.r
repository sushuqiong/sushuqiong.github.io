library(ggplot2); library(patchwork)
set.seed(55)
df <- data.frame(x = paste0("I", 1:8),
                 y = c(120, 90, 150, 5000, 12000, 180, 95, 140))
p_hi <- ggplot(df, aes(x, y)) +
  geom_col(fill = "#4DBBD5", width = .7) +
  coord_cartesian(ylim = c(4000, 12500)) +
  labs(x = NULL, y = NULL) +
  theme_classic() +
  theme(axis.text.x = element_blank(), axis.ticks.x = element_blank(),
        axis.line.x = element_blank())
p_lo <- ggplot(df, aes(x, y)) +
  geom_col(fill = "#4DBBD5", width = .7) +
  coord_cartesian(ylim = c(0, 200)) +
  labs(x = NULL, y = "读数") +
  theme_classic()
p_hi / p_lo + plot_layout(heights = c(1, 1.6))
