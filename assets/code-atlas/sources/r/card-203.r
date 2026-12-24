library(magrittr)
library(ggplot2); library(dplyr)
set.seed(571)
n <- 30
beta_x <- rnorm(n, .35, .12); se_y <- runif(n, .03, .07)
beta_y <- 0.45 * beta_x + rnorm(n, 0, .05)
mr <- data.frame(SNP = paste0("rs", 100000 + 1:n), beta_x, beta_y, se_y) %>%
  mutate(b = beta_y / beta_x, se_b = se_y / abs(beta_x),
         lo = b - 1.96 * se_b, hi = b + 1.96 * se_b)
w <- 1 / mr$se_y^2
ivw_b <- sum(w * mr$beta_y * mr$beta_x) / sum(w * mr$beta_x^2)
ivw_se <- sqrt(1 / sum(w * mr$beta_x^2))
top12 <- mr %>% arrange(desc(abs(beta_x))) %>% slice_head(n = 12)
fb <- bind_rows(top12 %>% select(SNP, b, lo, hi),
                data.frame(SNP = "IVW 合并", b = ivw_b,
                           lo = ivw_b - 1.96 * ivw_se, hi = ivw_b + 1.96 * ivw_se)) %>%
  mutate(SNP = factor(SNP, levels = rev(c(top12$SNP, "IVW 合并"))))
ggplot(fb, aes(b, SNP)) +
  geom_vline(xintercept = 0, linetype = "22", colour = "grey55") +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = .18, colour = "grey35", orientation = "y") +
  geom_point(aes(fill = SNP == "IVW 合并"), shape = 22, size = 2.8, colour = "grey20") +
  scale_fill_manual(values = c("FALSE" = "#3c6e9e", "TRUE" = "#c4713f"), guide = "none") +
  labs(x = "因果效应估计 (β)", y = NULL) +
  theme_classic()
