library(magrittr)
library(ggplot2)
library(dplyr)
df3 <- data.frame(Var = paste0("V", 1:8), t1 = c(3.1, 4.2, 2.8, 5.1, 3.9, 4.6, 2.2, 5.4),
                  t2 = c(2.2, 3.4, 2.1, 3.9, 4.4, 3.1, 1.8, 4.2))
df3 %>% mutate(Var = factor(Var, levels = rev(Var))) %>%
  ggplot(aes(y = Var)) +
  geom_segment(aes(x = t1, xend = t2, yend = Var), colour = "grey75", linewidth = .8) +
  geom_point(aes(x = t1), colour = "#3c6e9e", size = 2.2) +
  geom_point(aes(x = t2), colour = "#c4713f", size = 2.2) +
  labs(title = "配对棒棒糖图", x = "表达量", y = NULL,
       subtitle = "蓝：治疗前    橙：治疗后") +
  theme_classic(base_size = 12) +
  theme(legend.position = "none")
