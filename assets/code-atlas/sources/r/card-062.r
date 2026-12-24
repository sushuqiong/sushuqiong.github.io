library(survival); library(ggplot2); library(dplyr)
set.seed(62)
n <- 300
cohorts <- c("训练集", "验证集 A", "验证集 B")
d <- do.call(rbind, lapply(seq_along(cohorts), function(k) {
  set.seed(60 + k)
  data.frame(cohort = cohorts[k], time = rexp(n, .05), status = rbinom(n, 1, .8),
             age = rnorm(n, 60, 9), stage = sample(1:3, n, TRUE), score = rnorm(n))
}))

mods  <- c("年龄", "年龄 + 分期", "三因子")
forms <- list(Surv(time, status) ~ age,
              Surv(time, status) ~ age + stage,
              Surv(time, status) ~ age + stage + score)

res <- expand.grid(model = mods, cohort = cohorts, stringsAsFactors = FALSE)
res$model <- factor(res$model, levels = mods)
res$Cindex <- mapply(function(mi, co) {
  dd <- subset(d, cohort == co)
  as.numeric(concordance(coxph(forms[[mi]], data = dd))$concordance)
}, as.integer(res$model), res$cohort)

ggplot(res, aes(cohort, model, fill = Cindex)) +
  geom_tile(colour = "white", linewidth = 1.4) +
  geom_text(aes(label = sprintf("%.3f", Cindex)), size = 3.6, colour = "grey15") +
  scale_fill_gradient2(low = "#3c6e9e", mid = "#f4f7f9", high = "#c4713f",
                       midpoint = mean(res$Cindex)) +
  labs(x = NULL, y = NULL, fill = "C-index") +
  theme_minimal(base_size = 12) +
  theme(panel.grid = element_blank(), axis.text = element_text(colour = "grey20"))
