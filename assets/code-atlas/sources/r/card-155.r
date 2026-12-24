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
ring <- bind_rows(
  mk_arc(data.frame(Type = df$Type, N = df$N), inner = .24, outer = .44) %>%
    mutate(Class = paste("疗效", Type)),
  mk_arc(data.frame(Type = c("I", "II", "III", "IV"), N = c(90, 120, 100, 50)),
         inner = .50, outer = .70) %>% mutate(Class = paste("分期", Type)),
  mk_arc(data.frame(Type = c("男", "女"), N = c(210, 150)),
         inner = .76, outer = .96) %>% mutate(Class = paste("性别", Type)))
ggplot(ring) +
  geom_arc_bar(aes(x0 = 0, y0 = 0, r0 = r0, r = r, start = start, end = end, fill = Class),
               colour = "white") +
  scale_fill_manual(values = c(BLUE, c("#8c4a1f", "#c4713f", "#dda47c", "#f0d2ba"),
                               "#4f8a80", "#a8cfc7")) +
  coord_fixed() + theme_void() + theme(legend.position = "none")
