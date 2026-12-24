sig <- subset(result$diffRegulation, p.adj < 0.05)
top <- sig[order(sig$distance, decreasing = TRUE), ]
head(top[, c('gene', 'distance', 'Z', 'p.value', 'p.adj')], 50)
