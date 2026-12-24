net_benefit <- function(y, p, thr) {
  n <- length(y)
  vapply(thr, function(t) {
    pred <- p >= t
    tp <- sum(pred & y == 1); fp <- sum(pred & y == 0)
    tp / n - fp / n * (t / (1 - t))
  }, numeric(1))
}
thresholds <- seq(0.10, 0.60, by = 0.01)
nb <- net_benefit(df$event, df$p_combined, thresholds)
