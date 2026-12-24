library(dplyr)
library(magrittr)
res %>% mutate(FDR = p.adjust(pvalue, method = 'BH'))
