library(magrittr)
library(dplyr)
df %>% mutate(across(starts_with('gene'), log2))
