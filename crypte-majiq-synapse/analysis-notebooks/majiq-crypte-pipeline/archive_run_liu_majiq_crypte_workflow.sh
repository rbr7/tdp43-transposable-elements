#!/usr/bin/env bash
# run_liu_majiq_crypte_workflow.sh -- build -> deltapsi -> voila tsv -> crypTE-Exon calls.
# Prereqs: setup_majiq_academic_env.sh done, conda env active, liu_majiq_pipeline_settings.sh edited,
#          MAJIQ_LICENSE_FILE + BAMs + REF_GFF3 in place. See README.md.
set -euo pipefail
cd "$(dirname "$0")"; source liu_majiq_pipeline_settings.sh

bash majiq_build_liu_tdp43_bams.sh
bash calculate_liu_tdp43_deltapsi.sh
bash export_voila_tdp43_lsv_tables.sh

python identify_crypte_exon_hits_from_lsv.py \
    --voila-tsv "${VOILA_DIR}/${GRP1_NAME}_${GRP2_NAME}.deltapsi.tsv" \
    --rmsk-csv  "$RMSK_CSV" \
    --out-dir   "$CRYPTE_DIR" \
    --min-dpsi "$MIN_DPSI" --min-prob "$MIN_PROB" --slop "$TE_ENDPOINT_SLOP"

echo "ALL DONE. crypTE-Exon outputs in: $CRYPTE_DIR"
