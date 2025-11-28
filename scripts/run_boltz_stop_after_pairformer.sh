#!/usr/bin/env bash
# Runner script to invoke boltz predictor stopping after pairformer
# Usage: ./scripts/run_boltz_stop_after_pairformer.sh <batch_dir> <out_dir> [--seed N]
set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: $0 <batch_dir> <out_dir> [--seed N]"
  exit 2
fi

BATCH_DIR="$1"
OUT_DIR="$2"
shift 2

# default options
SEED_ARG=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    --seed)
      SEED_ARG=("--seed" "$2")
      shift 2
      ;;
    *)
      # pass-through any other options
      SEED_ARG+=("$1")
      shift
      ;;
  esac
done

# This script assumes `boltz` is on PATH. It will use --stop_after_pairformer
# to perform the pairformer-stage-only run and write embeddings.

boltz predict "$BATCH_DIR" \
  --out_dir "$OUT_DIR" \
  --write_embeddings \
  --use_msa_server \
  --stop_after_pairformer \
  --no_kernels \
  --method MD "${SEED_ARG[@]}"
