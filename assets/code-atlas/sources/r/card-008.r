library(magrittr)
library(tidyr)
df %>% pivot_wider(names_from = gene, values_from = expr)
