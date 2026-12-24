library(magrittr)
library(ggplot2)
library(dplyr)
set.seed(32)
age <- cut(rep(20:79, 2), breaks = seq(20, 80, 10), right = FALSE)
df2 <- data.frame(Age = age, Sex = rep(c("男", "女"), each = 60),
                  N = c(round(runif(60, 5, 40)), -round(runif(60, 5, 45))))
df2 <- df2 %>% group_by(Age, Sex) %>% summarise(N = sum(N), .groups = "drop")
lim <- max(abs(df2$N)) * 1.18
ggplot(df2, aes(Age, N, fill = Sex)) +
  geom_col(width = .82) +
  geom_hline(yintercept = 0, colour = "grey30", linewidth = .4) +
  geom_text(aes(label = abs(N), hjust = ifelse(N > 0, -0.15, 1.15)),
            size = 2.9, colour = "grey30") +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f")) +
  scale_y_continuous(labels = abs, limits = c(-lim, lim), expand = expansion(mult = c(0, 0))) +
  coord_flip() +
  labs(title = "镜像频数图（年龄 × 性别）", x = NULL, y = "人数") +
  theme_classic(base_size = 12) +
  theme(legend.position = "top", legend.title = element_blank())
