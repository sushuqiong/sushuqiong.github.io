library(glmnet); library(ggplot2); library(dplyr)
set.seed(591)
n <- 200; p <- 50
X <- matrix(rnorm(n * p), n, p, dimnames = list(NULL, paste0("Gene", 1:p)))
true_b <- c(rep(c(1.2, -1.0), 4), rep(0, p - 8))
y <- rbinom(n, 1, plogis(X %*% true_b * .6))
cvf <- cv.glmnet(X, y, family = "binomial", alpha = 1, nfolds = 10)
cvd <- data.frame(logL = log(cvf$lambda), cvm = cvf$cvm,
                  lo = cvf$cvlo, hi = cvf$cvup, nz = cvf$nzero)
ggplot(cvd, aes(logL, cvm)) +
  geom_errorbar(aes(ymin = lo, ymax = hi), width = .06, colour = "grey70", linewidth = .4) +
  geom_point(size = 2.2, colour = "#c4713f") +
  geom_vline(xintercept = log(c(cvf$lambda.min, cvf$lambda.1se)),
             linetype = "22", colour = "grey45") +
  scale_x_continuous(sec.axis = sec_axis(~ .,
    breaks = cvd$logL[round(seq(1, nrow(cvd), length.out = 6))],
    labels = cvd$nz[round(seq(1, nrow(cvd), length.out = 6))],
    name = "非零系数个数")) +
  labs(x = "log(λ)", y = "二项偏差") +
  theme_classic()
