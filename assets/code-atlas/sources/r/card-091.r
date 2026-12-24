library(microeco)
t2 <- trans_beta$new(dataset = mt, group = 'Group',
                     measure = 'bray')
t2$cal_ordination(method = 'PCoA')
t2$plot_ordination(plot_color = 'Group', plot_shape = 'Group',
                   plot_type = c('point', 'ellipse'))
