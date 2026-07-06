#!/usr/bin/env Rscript
# import-zheng-2023 -- step 2: extract the "Crispr" assay guide-count matrix from the legacy Seurat .qs
# into processed/grna_matrix.rds. Registry key `invivo_cortex`.
# REQUIRES R 4.4 + the `qs` package (legacy qs won't compile on R >= 4.6). Self-contained port of
# survey-import/build_grna_matrix_invivo_cortex.R.
suppressMessages({ library(qs); library(Matrix); library(SeuratObject); library(R.utils) })
base <- .get_config_path("LOCAL_ZHENG_2023_DATA_DIR")
gz   <- paste0(base, "raw/GSE249416_Perturb_sg.qs.gz")
qsf  <- sub("\\.gz$", "", gz)
out_dir <- paste0(base, "processed/"); dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
if (!file.exists(qsf)) R.utils::gunzip(gz, destname = qsf, remove = FALSE, overwrite = TRUE)

obj <- qs::qread(qsf)
a <- if ("Crispr" %in% names(obj@assays)) "Crispr" else
     grep("crispr|guide|grna|sgrna", names(obj@assays), ignore.case = TRUE, value = TRUE)[1]
stopifnot(!is.na(a))
m <- tryCatch(SeuratObject::GetAssayData(obj, assay = a, layer = "counts"),
              error = function(e) SeuratObject::GetAssayData(obj, assay = a, slot = "counts"))
m <- as(m, "CsparseMatrix"); storage.mode(m@x) <- "double"
saveRDS(m, file.path(out_dir, "grna_matrix.rds"))
write.csv(data.frame(id = rownames(m), name = rownames(m)), file.path(out_dir, "guide_features.csv"), row.names = FALSE)
cat(sprintf("wrote %d guides x %d cells -> %sgrna_matrix.rds\n", nrow(m), ncol(m), out_dir))
