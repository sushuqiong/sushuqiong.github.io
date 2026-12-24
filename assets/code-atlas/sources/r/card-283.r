library(ggplot2); library(ggrepel)
set.seed(36)
df <- data.frame(x = rnorm(30), y = rnorm(30),
                 gene = paste0("Gene", 1:30))
ggplot(df, aes(x, y)) +
  geom_point(colour = "#3c6e9e") +
  geom_text_repel(aes(label = gene), size = 3,
                  max.overlaps = 15,          # 最多避让次数
                  box.padding = .4,           # 标签间距
                  min.segment.length = 0) +   # 总是画引线
  theme_classic()
