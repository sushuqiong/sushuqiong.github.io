fit <- aov(expr ~ stage, data = df)
TukeyHSD(fit)
kruskal.test(expr ~ stage, data = df)
