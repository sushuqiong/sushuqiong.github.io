library(rms)
set.seed(301)
n <- 420
d <- data.frame(
  age = round(rnorm(n, 62, 9)),
  sex = factor(sample(c("男", "女"), n, TRUE)),
  stage = factor(sample(c("I", "II", "III"), n, TRUE,
                        prob = c(.35, .4, .25)), levels = c("I", "II", "III")),
  ldh = round(rnorm(n, 220, 55)))
lp <- -6 + .045 * d$age + .35 * (d$sex == "男") +
  .85 * as.numeric(d$stage) + .006 * d$ldh
d$y <- rbinom(n, 1, plogis(lp))
dd <- datadist(d); options(datadist = "dd")
fit <- lrm(y ~ age + sex + stage + ldh, data = d, x = TRUE, y = TRUE)
nom <- nomogram(fit, fun = plogis, funlabel = "3 年生存概率",
                fun.at = c(.1, .3, .5, .7, .9))
plot(nom, xfrac = .35)
