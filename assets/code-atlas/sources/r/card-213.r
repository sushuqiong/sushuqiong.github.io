library(magrittr)
library(ggplot2); library(dplyr); library(tidyr)
set.seed(611)
n <- 120
z1 <- rnorm(n); z2 <- rnorm(n)
dat <- data.frame(
  年龄 = round(rnorm(n, 58, 10)), BMI = rnorm(n, 24, 3),
  肿瘤大小 = 3 + .8 * z1 + rnorm(n, 0, .8),
  分期评分 = 2 + .9 * z1 + rnorm(n, 0, .7),
  CA199 = exp(.6 * z1 + rnorm(n, 3, .5)),
  NLR = (55 + 9 * z2 + rnorm(n, 0, 5)) / (30 - 8 * z2 + rnorm(n, 0, 4)))
cm <- cor(dat, method = "spearman")
pm <- matrix(NA, ncol(dat), ncol(dat), dimnames = dimnames(cm))
for (i in 1:ncol(dat)) for (j in 1:ncol(dat))
  pm[i, j] <- suppressWarnings(cor.test(dat[[i]], dat[[j]], method = "spearman",
                                        exact = FALSE)$p.value)
hc <- hclust(as.dist(1 - abs(cm)))
ord <- hc$labels[hc$order]
hm <- as.data.frame(cm) %>% mutate(V1 = rownames(.)) %>%
  pivot_longer(-V1, names_to = "V2", values_to = "r") %>%
  left_join(as.data.frame(pm) %>% mutate(V1 = rownames(.)) %>%
              pivot_longer(-V1, names_to = "V2", values_to = "P"), by = c("V1", "V2")) %>%
  filter(match(V1, ord) < match(V2, ord)) %>%
  mutate(V1 = factor(V1, levels = ord), V2 = factor(V2, levels = rev(ord)),
         star = case_when(P < .001 ~ "***", P < .01 ~ "**", P < .05 ~ "*", TRUE ~ ""))
ggplot(hm, aes(V1, V2, fill = r)) +
  geom_tile(colour = "white", linewidth = .6) +
  geom_text(aes(label = paste0(sprintf("%.2f", r), "\n", star)), size = 3, lineheight = .9) +
  scale_fill_gradient2(low = "#3c6e9e", mid = "white", high = "#c4713f",
                       midpoint = 0, limits = c(-1, 1), name = "Spearman r") +
  theme_minimal() + theme(panel.grid = element_blank(), axis.title = element_blank())
