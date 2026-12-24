library(ggplot2)
df3 <- data.frame(Group = c("A 型", "B 型", "C 型", "D 型"),
                  N = c(120, 240, 80, 160), rate = c(62, 48, 71, 55))
ggplot(df3, aes(x = Group, y = rate, width = N / 240)) +
  geom_col(fill = "#9dbfd8", colour = "grey40") +
  geom_text(aes(label = paste0(rate, "%\nn=", N)), vjust = -.35, size = 3, colour = "grey25") +
  scale_y_continuous(expand = expansion(mult = c(0, .22)), limits = c(0, 100)) +
  labs(y = "缓解率 (%)") + theme_classic()
