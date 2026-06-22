#!/usr/bin/env bash
# Download the Kokoro ONNX model into checkpoints/.
#
# IMPORTANT: this fork uses the *timestamped* model — it emits per-word alignment
# data that the engine's timestamped streaming path requires. The plain
# thewh1teagle/kokoro-onnx model does NOT emit alignments, so the engine panics
# on every generation (Option::unwrap() on None at koko.rs:917). Use the
# timestamped build from onnx-community. The voices file (download_voices.sh) is
# compatible with this model.
#
# curl (not wget) so this works on Windows / Git Bash too.
set -euo pipefail
mkdir -p checkpoints
curl -L --fail \
  "https://huggingface.co/onnx-community/Kokoro-82M-v1.0-ONNX-timestamped/resolve/main/onnx/model.onnx" \
  -o "checkpoints/kokoro-v1.0.onnx"
