#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
sha256sum -c SHA256SUMS >/dev/null
lean --version | grep 'version 4.19.0,'
for n in Saturacion TreintaDos; do
  lean -DwarningAsError=true "$n.lean" | tee "$tmp/$n.out"
done
cat "$tmp"/{Saturacion,TreintaDos}.out > "$tmp/lean.txt"
if grep -q 'sorryAx' "$tmp/lean.txt"; then exit 1; fi
diff -u Lean.txt "$tmp/lean.txt"
g++ -std=c++17 -Wall -O3 -ftrapv cierre.cpp -o "$tmp/cierre"
(cd "$tmp" && ./cierre) < original/J/listas.txt | tee "$tmp/cierre.txt"
for a in cierre extensiones testigos;do diff -u "$a.txt" "$tmp/$a.txt";done
for n in pares propio diez certificados;do
  python3 "$n.py" |tee "$tmp/$n.out"
done
cat "$tmp"/{pares,propio,diez,certificados}.out > "$tmp/datos.txt"
diff -u Datos.txt "$tmp/datos.txt"
if [[ ${1:-} == --completo ]];then
  bash original/J/comprobar.sh |tee "$tmp/J.log"
  diff -u original/J.log "$tmp/J.log"
  unzip -q original/Erdos_963_256.zip -d "$tmp/E"
  bash "$tmp/E/comprobar.sh" 2>&1 |tee "$tmp/E.log"
  diff -u original/E.log "$tmp/E.log"
fi
echo 'Nota Q comprobada.'
