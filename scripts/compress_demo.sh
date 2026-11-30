#!/usr/bin/env bash
set -euo pipefail
# Usage: bash scripts/compress_demo.sh <input_video> <sentinel|alisto>
if [ $# -lt 2 ]; then
  echo "Usage: bash scripts/compress_demo.sh <input_video> <sentinel|alisto>"
  exit 1
fi
IN="$1"
NAME="$2"
mkdir -p assets/media
ffmpeg -y -i "$IN" -t 12 -an -vf "scale='min(1280,iw)':-2,fps=30"   -c:v libx264 -preset slow -crf 28 -movflags +faststart   "assets/media/${NAME}-demo.mp4"
ls -lh "assets/media/${NAME}-demo.mp4"
