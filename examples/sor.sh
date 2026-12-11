#!/usr/bin/env bash
# Usage: ./sor.sh "Sorunuz" [path/to/mergisi-Bilge-9B-Q3_K_S.gguf]
# Bilge-9B is a base model: it continues text. A few "Soru:/Cevap:" examples
# make it answer like a chat; we stop when it starts the next "Soru:".
set -euo pipefail
Q="${1:?Kullanım: ./sor.sh \"Sorunuz\" [model.gguf]}"
M="${2:-mergisi-Bilge-9B-Q3_K_S.gguf}"
DIR="$(cd "$(dirname "$0")" && pwd)"
PROMPT="$(cat "$DIR/ornek-prompt.txt")
Soru: $Q
Cevap:"
llama-completion -m "$M" -p "$PROMPT" -n 300 -c 1024 --temp 0.3 --repeat-penalty 1.0 \
  -r "Soru:" --no-display-prompt -no-cnv 2>/dev/null | sed -e '/^Soru:/,$d' -e 's/ \[end of text\]//'
