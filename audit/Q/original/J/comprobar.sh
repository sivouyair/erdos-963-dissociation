#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
python3 orbitas.py > "$d/orbitas"
for s in once control; do
  g++ -std=c++17 -Wall -O3 -ftrapv "$s.cpp" -o "$d/$s"
done
for orden in primero segundo; do
  args=()
  if [ "$orden" = segundo ]; then args=(invertir); fi
  "$d/once" "${args[@]}" < "$d/orbitas" > "$d/directas" 2> "$d/familias"
  python3 verificar.py generar "$d/familias" "$d/directas" "$d/listas" > "$d/log"
  diff -u "$orden.txt" "$d/log"
  cat "$d/log"
  cmp listas.txt "$d/listas"
done
python3 verificar.py cierre listas.txt > "$d/cierre"
diff -u cierre.txt "$d/cierre"
cat "$d/cierre"
"$d/control" < listas.txt > "$d/control.txt"
diff -u control.txt "$d/control.txt"
cat "$d/control.txt"
python3 cotas.py
