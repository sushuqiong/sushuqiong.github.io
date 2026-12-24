library(magrittr)
library(ggplot2); library(dplyr)
# 生成扇形多边形的小工具
wedge <- function(cx, cy, r, p, id, col) {
  a <- c(0, cumsum(p / sum(p))) * 2 * pi
  do.call(rbind, lapply(seq_along(p), function(i) {
    tt <- seq(a[i], a[i + 1], length.out = 40)
    data.frame(x = cx + c(0, r * cos(tt), 0), y = cy + c(0, r * sin(tt), 0),
               grp = paste0(id, "-", i), fill = col[i])
  }))
}
df <- data.frame(Group = c("A 型", "B 型", "C 型", "D 型"), Total = c(48, 62, 35, 55))
comp <- data.frame(Group = rep(df$Group, each = 4),
                   Sub = rep(c("CR", "PR", "SD", "PD"), 4),
                   N = c(18, 16, 9, 5, 14, 26, 15, 7, 6, 11, 12, 6, 9, 18, 19, 9))
comp <- comp %>% group_by(Group) %>% mutate(p = N / sum(N)) %>% ungroup()
SLICE <- c("#3c6e9e", "#c4713f", "#4f8a80", "#c9a227")
pies <- do.call(rbind, lapply(seq_len(nrow(df)), function(i)
  wedge(i, df$Total[i] + 7, 5.6, comp$p[comp$Group == df$Group[i]], df$Group[i], SLICE)))
ggplot(df, aes(Group, Total)) +
  geom_col(width = .55, fill = "grey88", colour = "grey45") +
  geom_text(aes(y = Total / 2, label = Total), size = 3.6, colour = "grey26") +
  geom_polygon(data = pies, aes(x, y, group = grp, fill = fill), colour = "white", linewidth = .3) +
  scale_fill_manual(values = SLICE, labels = c("CR", "PD", "PR", "SD")) +
  labs(y = "例数") + theme_classic()
