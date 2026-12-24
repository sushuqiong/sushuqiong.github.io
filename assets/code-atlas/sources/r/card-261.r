library(magrittr)
library(rsample)
set.seed(21)
df <- data.frame(x1 = rnorm(200), x2 = rnorm(200))
df$y <- factor(rbinom(200, 1, plogis(df$x1 - df$x2)))
cv <- vfold_cv(df, v = 10, strata = y)     # 10 折分层交叉验证
boot <- bootstraps(df, times = 100)        # 100 次自助法
# 配合 tidymodels 评估
library(tidymodels)
wf <- workflow() %>% add_model(logistic_reg()) %>% add_formula(y ~ .)
fit_resamples(wf, cv, metrics = metric_set(roc_auc, accuracy)) %>%
  collect_metrics()
