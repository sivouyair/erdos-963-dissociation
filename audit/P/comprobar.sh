#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
lean --version | grep 'version 4.19.0,'
export LEAN_PATH="$dir"
for p in Ciclo Recuento Control Enlace Cuadriculas Maximo; do
 lean -DwarningAsError=true -o "$dir/$p.olean" "$p.lean" |tee "$dir/$p.log"
done
cat "$dir"/{Ciclo,Recuento,Control,Enlace,Cuadriculas,Maximo}.log >"$dir/lean.log"
if grep -q 'sorryAx' "$dir/lean.log"; then exit 1; fi
diff -u Lean.txt "$dir/lean.log"
g++ -std=c++17 -O3 sin17.cpp -o "$dir/sin17"
"$dir/sin17" > "$dir/filas.txt"
diff -u filas.txt "$dir/filas.txt"
for p in filas pares propio; do
 python3 "$p.py" |tee "$dir/$p.txt"
done
cat "$dir"/{filas,pares,propio}.txt > "$dir/todo.txt"
diff -u Calculos.txt "$dir/todo.txt"
echo 'Comprobaciones de la nota P terminadas.'
