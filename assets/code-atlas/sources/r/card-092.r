library(microeco)
t3 <- trans_diff$new(dataset = mt, method = 'lefse',
                     group = 'Group', alpha = 0.05, lefse_subgroup = NULL)
t3$plot_diff_bar(threshold = 2)
