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
b <- mk_arc(df, inner = 0.58, outer = 1)
ggplot(b) +
  geom_arc_bar(aes(x0 = 0, y0 = 0, r0 = r0, r = r, start = start, end = end, fill = Type),
               colour = "white", linewidth = 1.1) +
  annotate("text", x = 0, y = 0, label = "总计\n360 例", size = 3.8, colour = "grey30") +
  scale_fill_manual(values = BLUE) +
  coord_fixed() + theme_void() + theme(legend.position = "none")
