library(ggplot2); library(dplyr)
set.seed(221)
n <- 14
sw <- data.frame(id = factor(paste0("P", sprintf("%02d", 1:n)),
                             levels = rev(paste0("P", sprintf("%02d", 1:n)))),
                 start = 0, end = runif(n, 8, 30),
                 grp = sample(c("CR", "PR", "SD"), n, TRUE, prob = c(.5, .3, .2)))
ev <- data.frame(id = rep(sw$id, 2),
                 t = c(sw$end * runif(n, .3, .8), sw$end),
                 type = rep(c("进展", "末次随访"), each = n))
ggplot() +
  geom_segment(data = sw, aes(x = start, xend = end, y = id, yend = id, colour = grp),
               linewidth = 3.2, lineend = "round", alpha = .85) +
  geom_point(data = ev, aes(t, id, shape = type), size = 2.6, colour = "grey20", fill = "white") +
  scale_colour_manual(values = c("CR" = "#3c6e9e", "PR" = "#4f8a80", "SD" = "#8f959b")) +
  scale_shape_manual(values = c("进展" = 21, "末次随访" = 24)) +
  labs(x = "时间 (月)", y = NULL) +
  theme_classic() + theme(legend.position = "top", legend.title = element_blank())
