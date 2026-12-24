library(ggplot2); library(patchwork)
p1 <- ggplot(mtcars, aes(wt, mpg)) + geom_point() + theme_classic()
p2 <- ggplot(mtcars, aes(factor(cyl), mpg)) + geom_boxplot() + theme_classic()
p3 <- ggplot(mtcars, aes(hp)) + geom_histogram(bins = 15) + theme_classic()
# 自由布局：A 占左上，B 占左下，C 占整右列
design <- "
AACC
BBCC
"
p1 + p2 + p3 + plot_layout(design = design) +
  plot_annotation(title = "三图组合", tag_levels = "A")
