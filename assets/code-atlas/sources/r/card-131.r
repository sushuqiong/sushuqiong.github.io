library(ggplot2)
library(ggridges)
set.seed(61)
df <- data.frame(
  Group = factor(rep(c("Normal", "Stage I", "Stage II", "Stage III", "Stage IV"), each = 160),
                 levels = rev(c("Normal", "Stage I", "Stage II", "Stage III", "Stage IV"))),
  value = c(rnorm(160, 2.5, .8), rnorm(160, 3.6, .9), rnorm(160, 4.8, 1.0),
            rnorm(160, 6.1, 1.1), rnorm(160, 7.3, 1.25)))
ggplot(df, aes(value, Group, fill = after_stat(x))) +
  geom_density_ridges_gradient(scale = 2.2, rel_min_height = .01,
                               colour = "grey35", linewidth = .35, point_colour = NA) +
  scale_fill_gradientn(colours = c("#dbe6f0", "#9dbfd8", "#3c6e9e", "#1f4e79")) +
  scale_x_continuous(expand = c(.02, 0)) +
  labs(title = "不同病理分期的标志物表达分布",
       x = "表达量 (log2 TPM)", y = NULL) +
  theme_ridges(font_size = 11, grid = TRUE) +
  theme(axis.text.y = element_text(hjust = 0, colour = "grey15"),
        legend.position = "none",
        plot.title = element_text(face = "bold", size = 14))
