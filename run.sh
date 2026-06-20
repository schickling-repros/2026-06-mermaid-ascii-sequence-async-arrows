#!/usr/bin/env bash
# Reproduces the parse failure for async/lost-message arrows, then shows the
# sync arrow rendering fine as a control.
set -u
echo "=== async / lost (fails) ==="
mermaid-ascii -f repro.mmd
echo "=== sync (control, renders) ==="
mermaid-ascii -f sync-control.mmd
