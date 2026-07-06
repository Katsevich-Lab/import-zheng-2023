# import-zheng-2023

Import **Zheng et al. 2023** in-vivo cortex Perturb-seq (GEO GSE249416) and produce the guides × cells
gRNA-count matrix used by the sceptre3 guide-assignment benchmarking (registry key `invivo_cortex`). PMID 37790302.

- **Source:** `GSE249416_Perturb_sg.qs.gz` — a **legacy Seurat `.qs`** object; the `Crispr` assay holds the
  per-cell guide UMI counts.
- **⚠️ Requires R 4.4 + the `qs` package** (legacy `qs` does not compile on R ≥ 4.6). Run each step with a 4.4
  `Rscript`, e.g. `` `rig which 4.4-arm64` `` (the installed alias) or the explicit binary:
  `/Library/Frameworks/R.framework/Versions/4.4-arm64/Resources/bin/Rscript create_grna_matrix_2.R`.

## Pipeline
```sh
./run_all.sh   # download .qs.gz -> raw/ ; gunzip + qread + extract Crispr assay -> processed/grna_matrix.rds
```
Paths via `~/.research_config` (`LOCAL_ZHENG_2023_DATA_DIR=$LOCAL_EXTERNAL_DATA_DIR"zheng-2023/"`).

## Provenance / reproducibility
Self-contained port of `survey-import/build_grna_matrix_invivo_cortex.R`; under R 4.4 + qs it reproduces the
committed benchmarking `grna_matrix.rds` **byte-identically** (17 guides × 11,688 cells). Distribute via
`hpcc push/pull ZHENG_2023`.
