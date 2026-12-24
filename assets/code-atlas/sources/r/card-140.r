library(magrittr)
library(ggplot2)
library(dplyr)
set.seed(131)
df <- expand.grid(Month = 1:36, Series = c("门诊量", "住院量", "手术量")) %>%
  mutate(v = 100 + as.numeric(Series) * 22 + Month * c(.6, .35, .8) +
           sin(Month / 2.2) * 12 + rnorm(n(), 0, 6),
         y0 = as.numeric(Series))
# 折叠成层：每层代表一个量级区间，条带颜色由浅到深
brk <- 40
df <- df %>% mutate(layer = pmin(floor((v - min(v)) / brk), 3),
                    ymin = y0 + layer * .28, ymax = y0 + layer * .28 + .28,
                    fillv = layer)
ggplot(df) +
  geom_rect(aes(xmin = Month - .45, xmax = Month + .45,
                ymin = ymin, ymax = ymax, fill = fillv), colour = NA) +
  scale_fill_gradientn(colours = c("#e6eef5", "#9dbfd8", "#3c6e9e", "#1d3f5e")) +
  scale_y_continuous(breaks = 1:3, labels = c("门诊量", "住院量", "手术量")) +
  scale_x_continuous(breaks = seq(1, 36, 6), expand = c(.01, .01)) +
  labs(title = "三年业务量的地平线图", x = "月份", y = NULL) +
  theme_classic(base_size = 12) +
  theme(axis.line.y = element_blank(), axis.ticks.y = element_blank(),
        legend.position = "none",
        plot.title = element_text(face = "bold", size = 14))
