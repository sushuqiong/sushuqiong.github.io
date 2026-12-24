library(dplyr)
library(magrittr)
library(purrr); library(broom)
genes %>%
  map(~ glm(as.formula(paste('y ~', .x)), data = df, family = binomial) %>% tidy()) %>%
  bind_rows(.id = 'gene')
