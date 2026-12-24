library(survival); library(timeROC); library(ggplot2)
set.seed(292)
n <- 400
d2 <- data.frame(time = rexp(n, .04), status = rbinom(n, 1, .7), marker = rnorm(n))
d2$marker <- d2$marker - log(d2$time + 1) * .35
tt <- c(12, 36, 60)
r <- timeROC(T = d2$time, delta = d2$status, marker = d2$marker,
             cause = 1, times = tt, iid = FALSE)
cur <- do.call(rbind, lapply(seq_along(tt), function(k) {
  data.frame(Time = paste0(tt[k], " 月"),
             fpr = as.numeric(r$FP[, k]), tpr = as.numeric(r$TP[, k]))
}))
cur <- cur[is.finite(cur$fpr) & is.finite(cur$tpr), ]
lab <- sprintf("%s (AUC = %.3f)", paste0(tt, " 月"), as.numeric(r$AUC))
ggplot(cur, aes(fpr, tpr, colour = Time)) +
  geom_abline(slope = 1, intercept = 0, linetype = "22", colour = "grey70") +
  geom_line(linewidth = .95) +
  scale_colour_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80"), labels = lab) +
  coord_equal(xlim = c(0, 1), ylim = c(0, 1)) +
  labs(x = "1 - 特异度", y = "灵敏度", colour = NULL) +
  theme_classic(base_size = 11) +
  theme(legend.position = c(.68, .16),
        legend.background = element_rect(fill = "white", colour = NA))
