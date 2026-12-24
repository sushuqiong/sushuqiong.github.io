library(ggplot2)
p <- ggplot(mtcars, aes(wt, mpg)) + geom_point() + theme_classic()
# PNG：网页/幻灯片
ggsave("fig.png", p, width = 6, height = 4, dpi = 300, bg = "white")
# TIFF：部分期刊要求
ggsave("fig.tiff", p, width = 6, height = 4, dpi = 300,
       device = "tiff", compression = "lzw", bg = "white")
# PDF/SVG：矢量图，排版软件可再编辑
ggsave("fig.pdf", p, width = 6, height = 4)
# ragg 设备：抗锯齿更好、中文显示更稳
ggsave("fig_ragg.png", p, width = 6, height = 4, dpi = 300,
       device = ragg::agg_png)
