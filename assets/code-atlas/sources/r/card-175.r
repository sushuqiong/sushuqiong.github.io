library(magrittr)
library(ggplot2); library(dplyr)
set.seed(261)
df <- data.frame(Gene = paste0("G", 1:2000), logFC = rnorm(2000, 0, 1.1))
df$p <- 2^(-abs(df$logFC) * 2.2 + rnorm(2000, 3, 1.4))
df <- df %>% mutate(p = pmin(pmax(p, 1e-12), 1),
                    reg = case_when(logFC > 1 & p < .05 ~ "上调",
                                    logFC < -1 & p < .05 ~ "下调", TRUE ~ "不显著"),
                    A = 10 + logFC * .8 + rnorm(n(), 0, 1.5))
ggplot(df, aes(A, logFC, colour = reg)) +
  geom_point(size = .7, alpha = .55) +
  geom_hline(yintercept = 0, colour = "grey40") +
  geom_hline(yintercept = c(-1, 1), linetype = "22", colour = "grey60") +
  scale_colour_manual(values = c("上调" = "#c4713f", "下调" = "#3c6e9e", "不显著" = "grey82")) +
  labs(x = expression(log[2]~"平均表达"), y = expression(log[2]~"FC")) +
  theme_classic() + theme(legend.position = "top", legend.title = element_blank())
