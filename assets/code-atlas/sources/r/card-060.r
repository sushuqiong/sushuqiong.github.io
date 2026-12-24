# 依赖检查不自动安装包；请在独立 R 项目中按各包官方文档安装。
options(repos = c(CRAN = "https://mirrors.tuna.tsinghua.edu.cn/CRAN/"))
options(BioC_mirror = "https://mirrors.tuna.tsinghua.edu.cn/bioconductor/")
dependencies <- c("GSEABase", "GSVA", "cancerclass", "mixOmics", "sparrow", "sva", "ComplexHeatmap", "CoxBoost", "Mime")
missing <- dependencies[!vapply(dependencies, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) {
  message("尚需安装：", paste(missing, collapse = ", "))
  message("Bioconductor 包见 bioconductor.org；CoxBoost 与 Mime 见各自 GitHub 官方说明。")
} else {
  message("Mime1 相关依赖均已就绪。")
}
