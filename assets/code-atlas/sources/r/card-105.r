library(magrittr)
library(ggplot2)
library(dplyr)
set.seed(11)
df <- data.frame(Group = factor(rep(c("Control", "Treat A", "Treat B"), each = 45)),
                 value = c(rnorm(45, 5.2, 1.1), rnorm(45, 6.9, 1.6), rnorm(45, 8.1, 2.0)))
lvl <- levels(df$Group); df$y0 <- as.numeric(df$Group)
dens <- df %>% group_by(Group) %>% group_modify(~{
  d <- density(.x$value, n = 256)
  data.frame(value = d$x, dens = d$y / max(d$y))
}) %>% ungroup() %>% mutate(y0 = as.numeric(Group))
ggplot() +
  geom_polygon(data = dens, aes(value, y0 + 0.36 * dens, group = Group, fill = Group),
               alpha = .55, colour = "grey30", linewidth = .3) +
  geom_boxplot(data = df, aes(value, y0, group = Group), width = .10,
               outlier.shape = NA, fill = "white", linewidth = .35, colour = "grey20") +
  geom_point(data = df, aes(value, y0 - 0.22, colour = Group),
             position = position_jitter(height = .07, width = 0), size = 1, alpha = .55) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  scale_y_continuous(breaks = seq_along(lvl), labels = lvl, limits = c(.5, length(lvl) + .6)) +
  labs(title = "三组指标分布的云雨图", x = "测量值 (ng/mL)", y = NULL) +
  theme_classic(base_size = 12) +
  theme(legend.position = "none")
