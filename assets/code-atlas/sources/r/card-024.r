library(segmented)
lm_fit <- lm(y ~ x, data = df)
seg_fit <- segmented(lm_fit, seg.Z = ~x, npsi = 1)
breakpoint <- seg_fit$psi[1, 'Est.']
