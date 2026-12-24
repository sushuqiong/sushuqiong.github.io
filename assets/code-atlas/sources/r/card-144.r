library(magrittr)
library(ggplot2); library(dplyr); library(patchwork)
inter <- data.frame(
  combo = c("A∩B∩C", "A∩B", "A∩C", "B∩C", "A", "B", "C", "A∩B∩C∩D", "其余"),
  n     = c(186, 142, 118, 96, 74, 61, 44, 38, 22))
sets <- data.frame(Set = c("A", "B", "C", "D"), n = c(468, 402, 361, 96))
lev <- rev(inter$combo); set_lev <- c("D", "C", "B", "A")
inter$combo <- factor(inter$combo, levels = lev)
mem <- expand.grid(combo = lev, Set = set_lev) %>%
  mutate(on = mapply(function(cb, s) grepl(s, cb), combo, Set),
         combo = factor(combo, levels = lev), Set = factor(Set, levels = set_lev))
p_top <- ggplot(inter, aes(combo, n)) + geom_col(fill = "#3c6e9e", width = .6) +
  theme_classic() + theme(axis.text.x = element_blank(), axis.title.x = element_blank())
p_mid <- ggplot(mem, aes(combo, Set)) +
  geom_point(aes(colour = on), size = 3.4) +
  scale_colour_manual(values = c("TRUE" = "#1f4e79", "FALSE" = "grey85")) +
  theme_classic() + theme(legend.position = "none", axis.title = element_blank())
p_left <- ggplot(sets, aes(n, factor(Set, levels = set_lev))) +
  geom_col(fill = "grey62", width = .5) + theme_classic()
(p_left | p_mid) / (plot_spacer() | p_top) +
  plot_layout(heights = c(1, 1.35), widths = c(.72, 3.6))
