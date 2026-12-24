# library(phyloseq); library(ggplot2)
# alpha <- estimate_richness(ps, measures = c("Observed", "Chao1", "Shannon", "Simpson"))
# alpha$Group <- sample_data(ps)$Group
# library(tidyr)
# long <- pivot_longer(alpha, Observed:Simpson, names_to = "Index", values_to = "Value")
# ggplot(long, aes(Group, Value, fill = Group)) +
#   geom_boxplot(outlier.shape = NA) +
#   geom_jitter(width = .15, size = 1, alpha = .6) +
#   facet_wrap(~ Index, scales = "free_y") +
#   theme_classic()
cat("Shannon 兼顾丰富度与均匀度，是最常用的单一指标\n")
