#!/bin/bash
# NOTE: requires R 4.4 + qs (legacy qs won't compile on R>=4.6); run with the 4.4 Rscript.
set -euo pipefail
Rscript download_raw_1.R
Rscript create_grna_matrix_2.R
