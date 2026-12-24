library(magrittr)
library(ggplot2); library(dplyr)
set.seed(331)
n <- 180
risk <- sort(rnorm(n))
set.seed(332)
genes <- c("CXCL8", "IL6", "STAT3", "MMP9")
hm <- expand.grid(id = 1:n, Gene = genes) %>%
  mutate(Z = rnorm(n(), 0, .7) + risk[id] * .8,
         Z = pmax(pmin(Z, 2.5), -2.5),
         Gene = factor(Gene, levels = rev(genes)))
ggplot(hm, aes(id, Gene, fill = Z)) +
  geom_tile() +
  geom_vline(xintercept = n / 2, linetype = "22", colour = "grey45") +
  scale_fill_gradient2(low = "#3c6e9e", mid = "white", high = "#c4713f",
                       midpoint = 0, name = "Z-score") +
  labs(x = "按风险评分排序的样本", y = NULL) +
  theme_classic() + theme(axis.text.x = element_blank(), axis.ticks.x = element_blank())
