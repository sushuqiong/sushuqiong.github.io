library(dplyr); library(rstatix)
set.seed(14)
df <- data.frame(grp = rep(c("A", "B"), each = 40),
                 age = rnorm(80, 60, 10),
                 crp = rexp(80, .08),
                 wbc = rnorm(80, 7, 2))
markers <- c("age", "crp", "wbc")
res <- map_dfr(markers, function(m) {
  f <- as.formula(paste(m, "~ grp"))
  w <- wilcox.test(f, data = df)
  data.frame(var = m, P = w$p.value,
             med_A = median(df[[m]][df$grp == "A"]),
             med_B = median(df[[m]][df$grp == "B"]))
})
res$P.adj <- p.adjust(res$P, method = "BH")
res$star <- symnum(res$P.adj, cutpoints = c(0, .001, .01, .05, 1),
                   symbols = c("***", "**", "*", "ns"), legend = FALSE)
res
