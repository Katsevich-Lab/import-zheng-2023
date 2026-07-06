#!/usr/bin/env Rscript
# import-zheng-2023 -- step 1: download raw data.
# Zheng et al. 2023, "Massively parallel in vivo Perturb-seq reveals cell type-specific transcriptional
# networks in cortical development", GEO GSE249416 (mouse in-vivo cortex). PMID 37790302.
options(timeout = 4 * 60 * 60)
raw <- paste0(.get_config_path("LOCAL_ZHENG_2023_DATA_DIR"), "raw/")
dir.create(raw, recursive = TRUE, showWarnings = FALSE)
url <- "https://ftp.ncbi.nlm.nih.gov/geo/series/GSE249nnn/GSE249416/suppl/GSE249416_Perturb_sg.qs.gz"
download.file(url, file.path(raw, "GSE249416_Perturb_sg.qs.gz"), mode = "wb")
cat("downloaded ->", raw, "\n")
