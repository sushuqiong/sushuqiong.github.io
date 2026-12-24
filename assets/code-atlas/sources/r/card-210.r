library(magrittr)
library(glmnet); library(ggplot2); library(dplyr); library(tidyr)
set.seed(591)
n <- 200; p <- 50
X <- matrix(rnorm(n * p), n, p, dimnames = list(NULL, paste0("Gene", 1:p)))
true_b <- c(rep(c(1.2, -1.0), 4), rep(0, p - 8))
y <- rbinom(n, 1, plogis(X %*% true_b * .6))
fit <- glmnet(X, y, family = "binomial", alpha = 1)
cvf <- cv.glmnet(X, y, family = "binomial", alpha = 1, nfolds = 10)
cf <- as.matrix(fit$beta)
path <- as.data.frame(t(cf)) %>% mutate(logL = log(fit$lambda)) %>%
  pivot_longer(-logL, names_to = "Gene", values_to = "Coef")
sig_genes <- rownames(cf)[rowSums(cf != 0) > 0][1:12]
path <- path %>% filter(Gene %in% sig_genes)
ggplot(path, aes(logL, Coef, colour = Gene)) +
  geom_hline(yintercept = 0, colour = "grey75") +
  geom_line(linewidth = .8) +
  geom_vline(xintercept = log(c(cvf$lambda.min, cvf$lambda.1se)),
             linetype = "22", colour = "grey45") +
  labs(x = "log(λ)", y = "回归系数") +
  theme_classic() + theme(legend.text = element_text(size = 7.5))
