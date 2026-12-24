library(magrittr)
library(ggplot2)
library(dplyr)
set.seed(2026)
mk <- function(g, item, mu, sd, n = 12) data.frame(Group = g, Item = item, value = rnorm(n, mu, sd))
df <- rbind(
  mk("对照", "IL-6", 8, 1.6),   mk("模型", "IL-6", 14, 2.2),  mk("给药", "IL-6", 9.5, 1.8),
  mk("对照", "TNF-α", 6, 1.2),  mk("模型", "TNF-α", 11, 1.9), mk("给药", "TNF-α", 7.2, 1.4),
  mk("对照", "IL-1β", 5, 1.1),  mk("模型", "IL-1β", 9.5, 1.7), mk("给药", "IL-1β", 6.1, 1.3),
  mk("对照", "CRP", 3, .8),     mk("模型", "CRP", 7.5, 1.3),  mk("给药", "CRP", 4.2, .9))
df$Group <- factor(df$Group, levels = c("对照", "模型", "给药"))
df$Item  <- factor(df$Item,  levels = c("IL-6", "TNF-α", "IL-1β", "CRP"))
stat <- df %>% group_by(Item, Group) %>%
  summarise(m = mean(value), s = sd(value), .groups = "drop")
star <- df %>% group_by(Item) %>%
  summarise(p = t.test(value[Group == "模型"], value[Group == "对照"])$p.value, .groups = "drop") %>%
  left_join(stat %>% group_by(Item) %>% summarise(top = max(m + s), .groups = "drop"), by = "Item") %>%
  mutate(lab = as.character(cut(p, c(0, .001, .01, .05, 1), labels = c("***", "**", "*", "ns"))),
         y = top * 1.04)
ggplot(stat, aes(Item, m, fill = Group)) +
  geom_col(position = position_dodge(.78), width = .72, colour = "grey20", linewidth = .3) +
  geom_errorbar(aes(ymin = m - s, ymax = m + s), position = position_dodge(.78),
                width = .18, linewidth = .4, colour = "grey25") +
  geom_text(aes(Item, y, label = lab), data = star, inherit.aes = FALSE, size = 3.6) +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  scale_y_continuous(expand = expansion(mult = c(0, .12))) +
  labs(title = "三种处理下炎症因子的表达水平", x = NULL, y = "浓度 (pg/mL)") +
  theme_classic(base_size = 12) +
  theme(legend.position = "top", legend.title = element_blank())
