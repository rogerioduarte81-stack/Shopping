#!/usr/bin/env bash
set -euo pipefail

input="${1:-produto.jpg}"
output="${2:-produto-360.mp4}"

duration=10
fps=30
size=1080

if [[ ! -f "$input" ]]; then
  echo "Arquivo de entrada não encontrado: $input" >&2
  echo "Uso: $0 <imagem> <saida.mp4>" >&2
  exit 1
fi

ffmpeg -y \
  -loop 1 -i "$input" \
  -t "$duration" \
  -vf "scale=${size}:-2:force_original_aspect_ratio=decrease,pad=${size}:${size}:(ow-iw)/2:(oh-ih)/2:color=white,format=rgba,rotate=2*PI*t/${duration}:c=white:ow=${size}:oh=${size}" \
  -r "$fps" \
  -pix_fmt yuv420p \
  "$output"
