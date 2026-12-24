library(magrittr)
library(ggplot2); library(dplyr); library(ggsankey)
set.seed(191)
df <- data.frame(Stage = sample(c("I 期", "II 期", "III 期"), 300, TRUE, prob = c(.35, .4, .25)))
df$Treat <- ifelse(df$Stage == "I 期", sample(c("手术", "手术+化疗"), 300, TRUE, prob = c(.8, .2)),
            ifelse(df$Stage == "II 期", sample(c("手术+化疗", "放化疗"), 300, TRUE, prob = c(.6, .4)),
                   sample(c("放化疗", "靶向"), 300, TRUE, prob = c(.55, .45))))
df$Outcome <- ifelse(df$Treat %in% c("手术", "手术+化疗"),
                     sample(c("缓解", "进展"), 300, TRUE, prob = c(.75, .25)),
                     sample(c("缓解", "进展"), 300, TRUE, prob = c(.55, .45)))
lk <- df %>% make_long(Stage, Treat, Outcome)
ggplot(lk, aes(x = x, next_x = next_x, node = node, next_node = next_node,
               fill = node, label = node)) +
  geom_sankey(flow.alpha = .55, node.colour = "white") +
  geom_sankey_label(size = 3, colour = "grey10", fill = "white", alpha = .85) +
  scale_x_discrete(labels = c("分期", "治疗方式", "结局")) +
  theme_void() + theme(legend.position = "none")
