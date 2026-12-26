#!/usr/bin/env bash
# Converte uma gravação (.webm/.mp4) em assets/demo.gif com paleta otimizada.
# Uso: scripts/make-gif.sh ~/Videos/Screencasts/Screencast_20261206_063528.webm [largura] [fps]
set -euo pipefail

IN="${1:?Uso: $0 <video> [largura=960] [fps=15]}"
WIDTH="${2:-960}"
FPS="${3:-15}"
OUT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)/assets/demo.gif"
PALETTE="$(mktemp --suffix=.png)"
trap 'rm -f "$PALETTE"' EXIT

command -v ffmpeg >/dev/null || { echo "Instale o ffmpeg: sudo apt install ffmpeg (ou sudo dnf install ffmpeg no Fedora)" >&2; exit 1; }

FILTERS="fps=${FPS},scale=${WIDTH}:-1:flags=lanczos"
ffmpeg -v error -y -i "$IN" -vf "${FILTERS},palettegen=stats_mode=diff" "$PALETTE"
ffmpeg -v error -y -i "$IN" -i "$PALETTE" \
  -lavfi "${FILTERS}[x];[x][1:v]paletteuse=dither=bayer:bayer_scale=5:diff_mode=rectangle" "$OUT"

echo "GIF gerado: $OUT ($(du -h "$OUT" | cut -f1))"
echo "Dica: se passar de ~10 MB, rode de novo com largura 720 e fps 12."
