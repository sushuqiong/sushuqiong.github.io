library(corrplot)
set.seed(15)
m <- cor(matrix(rnorm(600), 100, 6,
                dimnames = list(NULL, c("年龄", "BMI", "CRP", "WBC", "NLR", "分期"))),
         method = "spearman")
corrplot(m, method = "circle", type = "upper",
         col = colorRampPalette(c("#3c6e9e", "white", "#c4713f"))(200),
         addCoef.col = "grey20", tl.col = "grey20", tl.srt = 45)
