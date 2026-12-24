library(magrittr)
# 概念示例：外层 5 折评估，内层 3 折调参
library(rsample); library(tidymodels)
set.seed(33)
df <- data.frame(x1 = rnorm(200), x2 = rnorm(200))
df$y <- factor(rbinom(200, 1, plogis(df$x1)))
outer <- vfold_cv(df, v = 5)
spec <- logistic_reg(penalty = tune(), mixture = 1) %>% set_engine("glmnet")
wf <- workflow() %>% add_model(spec) %>% add_formula(y ~ .)
res <- lapply(outer$splits, function(sp) {
  inner <- vfold_cv(analysis(sp), v = 3)
  tr <- tune_grid(wf, inner, grid = 5,
                  metrics = metric_set(roc_auc))
  best <- select_best(tr, "roc_auc")
  fit_wf <- finalize_workflow(wf, best) %>% fit(analysis(sp))
  predict(fit_wf, assessment(sp), type = "prob") %>%
    bind_cols(assessment(sp)) %>% roc_auc(y, .pred_1)
})
mean(sapply(res, function(x) x$.estimate))
