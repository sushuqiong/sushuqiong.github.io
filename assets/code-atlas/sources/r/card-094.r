library(phyloseq)
ord <- ordinate(ps, method = 'PCoA', distance = 'bray')
plot_ordination(ps, ord, color = 'Group') +
  stat_ellipse()
plot_bar(ps, fill = 'Phylum')
