library(tidyverse)
df %>% filter(!is.na(score))
df %>% replace_na(list(score = 0))
