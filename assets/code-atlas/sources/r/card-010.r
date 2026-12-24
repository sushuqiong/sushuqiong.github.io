library(magrittr)
library(dplyr)
df %>% mutate(group = case_when(
  cox_p >= 0.05 ~ 'NS',
  HR > 1 ~ 'Risk',
  TRUE ~ 'Protective'))
