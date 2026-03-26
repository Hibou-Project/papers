#!/usr/bin/env bash

set -euo pipefail

shopt -s nullglob
mkdir -p ./resources/svg

jobs="${JOBS:-}"
if [[ -z "$jobs" ]]; then
  if command -v nproc >/dev/null 2>&1; then
    jobs="$(nproc)"
  else
    jobs=4
  fi
fi

convert_drawio() {
  local file="$1"
  local fn out_svg tmp_pdf

  [[ -f "$file" ]] || return 0

  fn="$(basename "$file" .drawio)"
  out_svg="./resources/svg/$fn.svg"

  # Skip conversion when output exists and is not older than the source.
  if [[ -f "$out_svg" && ! "$file" -nt "$out_svg" ]]; then
    echo "[skip] $out_svg is up-to-date"
    return 0
  fi

  tmp_pdf="$(mktemp "/tmp/${fn}.XXXXXX.pdf")"
  trap 'rm -f "$tmp_pdf"' RETURN

  drawio -x -f pdf "$file" -o "$tmp_pdf"
  inkscape "$tmp_pdf" --export-plain-svg="$out_svg" -y 0.0
  echo "[ok] generated $out_svg"
}

export -f convert_drawio

files=(./draw.io/*.drawio)
if ((${#files[@]} > 0)); then
  printf '%s\0' "${files[@]}" | xargs -0 -n1 -P "$jobs" -r bash -c 'convert_drawio "$1"' _
fi

typst compile report.typ  Hibou-Project_report.pdf
