#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
command -v xelatex >/dev/null || { echo "Cần cài TeX Live/MacTeX hoặc MiKTeX có XeLaTeX." >&2; exit 1; }
mkdir -p build
for source in figures/diagrams/*.tex; do
  name="$(basename "$source" .tex)"
  xelatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=figures/diagrams "$source" >"build/figure-$name.log" 2>&1 || { tail -50 "build/figure-$name.log"; exit 1; }
done
for pass in 1 2 3; do
  xelatex -interaction=nonstopmode -halt-on-error -file-line-error -output-directory=build main.tex >build/xelatex-console.log 2>&1 || { tail -60 build/xelatex-console.log; exit 1; }
done
if rg -q 'Citation .* undefined|Reference .* undefined|There were undefined' build/main.log; then
  echo "Còn trích dẫn/tham chiếu chưa giải quyết; xem build/main.log" >&2
  exit 1
fi
cp build/main.pdf Stratus_Cloud_Report.pdf
printf 'Đã tạo %s/Stratus_Cloud_Report.pdf\n' "$PWD"
