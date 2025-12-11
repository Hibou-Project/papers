#!/usr/bin/env bash

shopt -s nullglob
mkdir -p ./resources/svg

for file in ./draw.io/*.drawio; do
  if [[ -f "$file" ]]; then
    fn="$(basename "$file" .drawio)"
    drawio -x -o "./resources/svg/$fn.svg" -f svg "$file"
  fi
done

typst compile report.typ  Hibou-Project_report.pdf
