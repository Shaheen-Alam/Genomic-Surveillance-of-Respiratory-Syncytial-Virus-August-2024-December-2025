#!/usr/bin/env bash
# Reproduce everything in the paper that this repository covers.
set -euo pipefail
cd "$(dirname "$0")"

echo "=============================================================="
echo " Part 1/2  Table 1 and Table 2  (surveillance register)"
echo "=============================================================="
cd tables
python3 python/tables_from_public.py \
        --data data/rsv_analysis_deidentified.csv --out outputs
cd ..

echo
echo "=============================================================="
echo " Part 2/2  Figures 4-9 and Supplementary Tables S2-S28"
echo "=============================================================="
cd glycosylation
./run_all.sh
cd ..

echo
echo "All parts completed. Outputs are in tables/outputs/ and glycosylation/output/."
