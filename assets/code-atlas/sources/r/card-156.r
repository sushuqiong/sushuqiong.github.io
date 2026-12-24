library(magrittr)
library(ggplot2); library(dplyr); library(ggforce)
df <- data.frame(Type = factor(c("CR", "PR", "SD", "PD"), levels = c("CR", "PR", "SD", "PD")),
                 N = c(62, 148, 96, 54))
BLUE <- c("#1f4e79", "#3c6e9e", "#7aa8cc", "#bdd3e4")
arc_xy <- function(theta, r) data.frame(x = r * sin(theta), y = r * cos(theta))
mk_arc <- function(d, start0 = 0, span = 2 * pi, inner = 0, outer = 1) {
  d %>% mutate(frac = N / sum(N), end = start0 + cumsum(frac) * span,
               start = c(start0, head(end, -1)), mid = (start + end) / 2,
               r0 = inner, r = outer)
}
d4 <- mk_arc(df, start0 = -pi / 2, span = pi) %>%
  mutate(lab = sprintf("%.1f%%", frac * 100)) %>%
  bind_cols(arc_xy(.$mid, 0.62))
ggplot(d4) +
  geom_arc_bar(aes(x0 = 0, y0 = 0, r0 = r0, r = r, start = start, end = end, fill = Type),
               colour = "white", linewidth = 1.1) +
  geom_text(aes(x, y, label = lab), colour = "white", size = 3, fontface = "bold") +
  geom_hline(yintercept = 0, colour = "grey40") +
  annotate("text", x = 0, y = -0.13, label = "n = 360", size = 2.9, colour = "grey40") +
  scale_fill_manual(values = BLUE) +
  coord_fixed(ylim = c(-0.25, 1.2)) + theme_void() + theme(legend.position = "none")
