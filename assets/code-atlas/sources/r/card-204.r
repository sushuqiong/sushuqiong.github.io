library(magrittr)
library(ggplot2); library(dplyr)
set.seed(571)
n <- 30
beta_x <- rnorm(n, .35, .12); se_y <- runif(n, .03, .07)
beta_y <- 0.45 * beta_x + rnorm(n, 0, .05)
mr <- data.frame(SNP = paste0("rs", 100000 + 1:n), beta_x, beta_y, se_y)
loo <- lapply(1:n, function(i) {
  wi <- 1 / mr$se_y[-i]^2
  bi <- sum(wi * mr$beta_y[-i] * mr$beta_x[-i]) / sum(wi * mr$beta_x[-i]^2)
  sei <- sqrt(1 / sum(wi * mr$beta_x[-i]^2))
  data.frame(SNP = mr$SNP[i], b = bi, lo = bi - 1.96 * sei, hi = bi + 1.96 * sei)
}) %>% bind_rows()
w <- 1 / mr$se_y^2
ivw_b <- sum(w * mr$beta_y * mr$beta_x) / sum(w * mr$beta_x^2)
ivw_se <- sqrt(1 / sum(w * mr$beta_x^2))
loo <- bind_rows(loo, data.frame(SNP = "全部 SNP", b = ivw_b,
                                 lo = ivw_b - 1.96 * ivw_se, hi = ivw_b + 1.96 * ivw_se)) %>%
  mutate(SNP = factor(SNP, levels = rev(c(mr$SNP, "全部 SNP"))))
ggplot(loo, aes(b, SNP)) +
  geom_vline(xintercept = 0, linetype = "22", colour = "grey55") +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = .15, colour = "grey40", orientation = "y") +
  geom_point(aes(fill = SNP == "全部 SNP"), shape = 22, size = 2.4, colour = "grey20") +
  scale_fill_manual(values = c("FALSE" = "#4f8a80", "TRUE" = "#c4713f"), guide = "none") +
  labs(x = "IVW 因果效应 (β)", y = NULL) +
  theme_classic() + theme(axis.text.y = element_text(size = 6.8))
