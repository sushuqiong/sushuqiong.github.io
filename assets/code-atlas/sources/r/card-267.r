library(magrittr)
library(themis); library(tidymodels)
set.seed(27)
n <- 1000
df <- data.frame(x1 = rnorm(n), x2 = rnorm(n))
df$y <- factor(rbinom(n, 1, plogis(-4 + 1.5 * df$x1)))   # 阳性约 5%
table(df$y)
rec <- recipe(y ~ ., data = df) %>%
  step_smote(y, over_ratio = .5)          # SMOTE 合成少数类
# 或 step_upsample / step_downsample
rec_prep <- prep(rec)
baked <- bake(rec_prep, new_data = NULL)
table(baked$y)
