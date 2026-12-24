library(tableone)
tab1 <- CreateTableOne(vars = c('age', 'stage', 'grade'),
  strata = 'group', data = df)
print(tab1, showAllLevels = TRUE)
