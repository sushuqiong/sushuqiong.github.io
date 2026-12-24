library(patchwork)
p1 + p2 + p3 +
  plot_layout(ncol = 2) +
  plot_annotation(tag_levels = 'A')
