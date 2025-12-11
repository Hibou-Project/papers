#!/usr/bin/env bash

shopt -s nullglob
mkdir -p ./resources/svg

for file in ./draw.io/*.drawio; do
  if [[ -f "$file" ]]; then
    fn="$(basename "$file" .drawio)"
    drawio -x -f pdf "$file" -o tmp.pdf && inkscape tmp.pdf --export-plain-svg="./resources/svg/$fn.svg" -y 0.0 && rm tmp.pdf
  fi
done

typst compile report.typ  Hibou-Project_report.pdf
