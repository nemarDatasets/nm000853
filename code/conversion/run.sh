#!/usr/bin/env bash
# Re-run the BIDS conversion of zenodo_8108750 from the raw exports of https://zenodo.org/records/8108750 (converter commit db69ab7eac).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at sourcedata/zenodo_8108750/ instead of the campaign path
# (<PATH_TO_DATA>). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
# Not runnable from this copy alone: census_measure.json and the raw exports are not included (see code/README).
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id zenodo_8108750 --source "$ROOT/sourcedata/zenodo_8108750" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/zenodo_8108750.json" --commit db69ab7eac
