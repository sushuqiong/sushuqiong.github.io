library(Mime1)
load('Example.cohort.Rdata'); load('genelist.Rdata')
res <- ML.Dev.Prog.Sig(
  train_data = list_train_vali_Data$Dataset1,
  list_train_vali_Data = list_train_vali_Data,
  unicox.filter.for.candi = TRUE, unicox_p_cutoff = 0.05,
  candidate_genes = genelist,
  mode = 'all', nodesize = 5, seed = 5201314)
