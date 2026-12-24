library(rms)
set.seed(37)
n <- 400
df <- data.frame(
  age = round(rnorm(n, 62, 9)),
  tumor_size = round(rnorm(n, 4, 1.5), 1),
  nlr = round(rlnorm(n, 0, .4), 2),
  stage = factor(sample(c("I", "II", "III"), n, TRUE,
                        prob = c(.35, .4, .25)), levels = c("I", "II", "III")))
lp <- -6 + .04 * df$age + .3 * df$tumor_size +
  .5 * log(df$nlr) + .8 * as.numeric(df$stage)
df$recurrence <- rbinom(n, 1, plogis(lp))
dd <- datadist(df); options(datadist = "dd")
fit <- lrm(recurrence ~ age + tumor_size + nlr + stage, data = df,
           x = TRUE, y = TRUE)
nom <- nomogram(fit, fun = plogis, funlabel = "复发风险",
                fun.at = c(.1, .3, .5, .7, .9))
plot(nom, xfrac = .35)
