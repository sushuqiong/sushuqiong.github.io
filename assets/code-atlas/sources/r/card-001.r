library(tidyverse)
df %>% filter(expr > 5) %>% arrange(desc(expr)) %>% head()
