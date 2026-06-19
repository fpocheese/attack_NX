#!/usr/bin/env bash
set -euo pipefail

HOST="${1:-127.0.0.1}"
PORT="${2:-5500}"
PYTHON_BIN="${PYTHON_BIN:-python}"

"$PYTHON_BIN" hil_v71_split/hil_policy_node.py \
  --host "$HOST" \
  --port "$PORT" \
  --agent-id 3 \
  --source-agent 3 \
  --model-dir models
