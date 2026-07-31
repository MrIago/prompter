#!/usr/bin/env bash
# Copia o conteúdo de um arquivo (ou do stdin) para o clipboard do sistema.
# Uso: copy.sh <arquivo>   |   cat x.txt | copy.sh
set -euo pipefail

if [ $# -ge 1 ]; then
  [ -f "$1" ] || { echo "arquivo não encontrado: $1" >&2; exit 1; }
  SRC="$1"
else
  SRC=$(mktemp)
  cat > "$SRC"
  trap 'rm -f "$SRC"' EXIT
fi

copy_with() { "$@" < "$SRC"; }

if command -v pbcopy >/dev/null 2>&1; then                    # macOS
  copy_with pbcopy
elif command -v clip.exe >/dev/null 2>&1; then                # WSL
  copy_with clip.exe
elif [ -n "${WAYLAND_DISPLAY:-}" ] && command -v wl-copy >/dev/null 2>&1; then
  copy_with wl-copy
elif command -v xclip >/dev/null 2>&1; then
  copy_with xclip -selection clipboard
elif command -v xsel >/dev/null 2>&1; then
  copy_with xsel --clipboard --input
elif command -v wl-copy >/dev/null 2>&1; then
  copy_with wl-copy
else
  echo "nenhuma ferramenta de clipboard encontrada (instale xclip, xsel ou wl-clipboard)" >&2
  exit 1
fi

echo "copiado pro clipboard ($(wc -c < "$SRC") bytes)"
