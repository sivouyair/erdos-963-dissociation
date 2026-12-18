#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
root=$PWD
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 ocho.py
python3 orbitas.py >"$tmp/orbits"
for n in once cierre; do
  g++ -std=c++17 -O3 -Wall -fsanitize=undefined -fno-sanitize-recover=all "$n.cpp" -o "$tmp/$n"
done
cd "$tmp"
./once < orbits > lines 2> families
python3 "$root/familias.py" | tee log
diff -u "$root/familias.txt" log
cmp nuevas "$root/listas.txt"
./cierre <nuevas | tee cierre.txt
for f in cierre extensiones testigos; do cmp "$f.txt" "$root/$f.txt"; done
python3 "$root/certificados.py" | tee certificados.txt
cmp certificados.txt "$root/certificados.txt"
echo 'Positivos comprobados.'
