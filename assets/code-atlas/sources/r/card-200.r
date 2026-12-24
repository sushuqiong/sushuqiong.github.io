library(magrittr)
library(ggplot2); library(dplyr)
cancers <- c("ACC","BLCA","BRCA","CESC","COAD","GBM","HNSC","KIRC",
             "KIRP","LIHC","LUAD","LUSC","OV","PRAD","STAD","THCA")
set.seed(561)
HR <- c(1.9, 1.3, 0.9, 1.6, 1.4, 2.2, 1.2, 0.7, 1.0, 1.5, 1.8, 1.6, 0.8, 0.75, 1.25, 0.95)
se <- runif(16, .12, .28)
fr <- data.frame(Cancer = cancers, HR = HR,
                 lo = exp(log(HR) - 1.96 * se), hi = exp(log(HR) + 1.96 * se)) %>%
  mutate(P = 2 * pnorm(-abs(log(HR) / se)), sig = P < .05,
         lab = sprintf("%.2f (%.2f-%.2f)", HR, lo, hi),
         Cancer = factor(Cancer, levels = rev(cancers)))
ggplot(fr, aes(HR, Cancer)) +
  geom_vline(xintercept = 1, linetype = "22", colour = "grey55") +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = .18, colour = "grey35", orientation = "y") +
  geom_point(aes(fill = sig), shape = 22, size = 3, colour = "grey20") +
  geom_text(aes(x = 3.6, label = lab), hjust = 0, size = 2.9) +
  scale_x_continuous(trans = "log", limits = c(.45, 8.2), breaks = c(.5, 1, 2, 4)) +
  scale_fill_manual(values = c("TRUE" = "#c4713f", "FALSE" = "#8f959b"), guide = "none") +
  labs(x = "风险比 HR（对数刻度）", y = NULL) +
  theme_classic()
