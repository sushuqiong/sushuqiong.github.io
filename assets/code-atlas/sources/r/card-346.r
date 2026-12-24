library(dplyr)
library(magrittr)
library(stringr)
files <- list.files("raw/", pattern = "\\.fq\\.gz$", full.names = TRUE)
# 统一命名：SRR12345_1.fq.gz -> sample001_R1.fastq.gz
new <- files %>%
  basename() %>%
  str_replace("\\.fq\\.gz$", ".fastq.gz") %>%
  str_replace("_(\\d)\\.", "_R\\1.")
file.rename(files, file.path("renamed/", new))
# 按前缀归档到子目录
for (f in list.files("out/", full.names = TRUE)) {
  grp <- str_extract(basename(f), "^[^_]+")
  dir.create(file.path("archive", grp), showWarnings = FALSE)
  file.copy(f, file.path("archive", grp, basename(f)))
}
