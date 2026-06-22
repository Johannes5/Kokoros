#!/usr/bin/env bash
# Download the unified voices binary into data/. Compatible with both the plain
# and the timestamped Kokoro models. curl (not wget) for Windows / Git Bash.
set -euo pipefail
mkdir -p data
curl -L --fail \
  "https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files-v1.0/voices-v1.0.bin" \
  -o "data/voices-v1.0.bin"
