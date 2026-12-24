library(magrittr)
library(tidyr)
df <- data.frame(id = 1:3,
                 crp_pre = c(12, 30, 8), crp_post = c(5, 18, 6),
                 esr_pre = c(20, 45, 15), esr_post = c(12, 30, 10))
df %>% pivot_longer(
  -id,
  names_to = c("marker", "time"),
  names_pattern = "(.+)_(pre|post)",
  values_to = "value")
