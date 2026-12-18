#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for f in familias.py local.py once.txt doce.txt;do cmp "$f" "../U/$f";done
for p in algebra chicos tablas filtro contraste;do
 python3 "$p.py" > "$tmp/$p.txt"
 diff -u "$p.txt" "$tmp/$p.txt"
 echo "V $p OK"
done
cp contraste.py limites.py "$tmp/"
(cd "$tmp";python3 limites.py >limites.txt)
for f in limites insumos;do cmp "$tmp/$f.txt" "$f.txt";done
for name in ciclo exhaustivo;do
 g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all "$name.cpp" -o "$tmp/$name"
 "$tmp/$name" <insumos.txt |tee "$tmp/$name.txt"
 diff -u "$name.txt" "$tmp/$name.txt"
done
echo "Cálculos de V corregida comprobados"
