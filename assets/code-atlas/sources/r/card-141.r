library(ggplot2)
library(ggforce)
set.seed(141)
df <- data.frame(
  A = sample(c(TRUE, FALSE), 300, TRUE, prob = c(.60, .40)),
  B = sample(c(TRUE, FALSE), 300, TRUE, prob = c(.50, .50)),
  C = sample(c(TRUE, FALSE), 300, TRUE, prob = c(.40, .60)))
n <- list(A = sum(df$A & !df$B & !df$C), B = sum(!df$A & df$B & !df$C),
          C = sum(!df$A & !df$B & df$C), AB = sum(df$A & df$B & !df$C),
          AC = sum(df$A & !df$B & df$C), BC = sum(!df$A & df$B & df$C),
          ABC = sum(df$A & df$B & df$C))
circ <- data.frame(x0 = c(-.5, .5, 0), y0 = c(0, 0, .87), r = 1, Set = c("A", "B", "C"))
lab <- data.frame(x = c(-1.05, 1.05, 0, 0, -.46, .46, 0),
                  y = c(-.28, -.28, 1.48, -.55, .62, .62, .33),
                  txt = c(n$A, n$B, n$C, n$AB, n$AC, n$BC, n$ABC))
setlab <- data.frame(x = c(-1.9, 1.9, 0), y = c(.02, .02, 2.05),
                     Set = c("基因集 A", "基因集 B", "基因集 C"))
ggplot() +
  geom_circle(data = circ, aes(x0 = x0, y0 = y0, r = r, fill = Set),
              alpha = .33, colour = "grey30", linewidth = .6) +
  geom_text(data = lab, aes(x, y, label = txt), size = 4.6, colour = "grey10") +
  geom_text(data = setlab, aes(x, y, label = Set), size = 4.2, colour = "grey25") +
  scale_fill_manual(values = c("#3c6e9e", "#c4713f", "#4f8a80")) +
  coord_equal(xlim = c(-2.45, 2.45), ylim = c(-1.1, 2.3), clip = "off") +
  labs(title = "三个基因集的重叠关系") +
  theme_void() +
  theme(legend.position = "none",
        plot.title = element_text(face = "bold", size = 15, hjust = .5))
