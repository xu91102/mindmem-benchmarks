#!/usr/bin/env bash
set -euo pipefail

D=research/fidelity/repair
R="$D/reconsider"
export MINDMEM_REPAIR_COHORT=path MINDMEM_CALL_STUDY=yes MINDMEM_CONTRAST_STUDY=yes
export MINDMEM_CONDITION_STUDY=yes MINDMEM_OBSERVED_STUDY=yes MINDMEM_WITNESS_STUDY=yes
export MINDMEM_REVISION_STUDY=yes MINDMEM_RECONSIDER_STUDY=yes
unset MINDMEM_LOCAL_REPAIR_STUDY MINDMEM_TRANSFER_INPUTS MINDMEM_REPAIR_LIVE MINDMEM_SYNTHETIC_LIVE
shasum -a 256 -c "$R/verification.sha256"
node "$D/score.ts" --verify "$R/results.json"
python3.12 -IB "$D/observed/paired.py" "$R/results.json"
python3.12 -IB "$R/audit.py"
python3.12 -IB "$R/probe-audit.py"
