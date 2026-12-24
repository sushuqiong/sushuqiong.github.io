library(magrittr)
library(dplyr)
expr %>% left_join(clin, by = 'sample_id')
