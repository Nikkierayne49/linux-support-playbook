#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="${1:-./support-logs}"
mkdir -p "$OUT_DIR"

journalctl -xb > "$OUT_DIR/journal-boot.txt" || true
lsblk -f > "$OUT_DIR/lsblk.txt" || true
df -h > "$OUT_DIR/df.txt" || true
free -h > "$OUT_DIR/free.txt" || true

echo "Collected logs in $OUT_DIR"
