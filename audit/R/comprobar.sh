#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
sha256sum -c SHA256SUMS
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
lean --version | grep 'version 4.19.0,'
export LEAN_PATH="$tmp"
for n in Seis TreintaDos Diametro Interseccion Puente; do
  lean -DwarningAsError=true -o "$tmp/$n.olean" "$n.lean" | tee "$tmp/$n.txt"
done
cat "$tmp"/{Seis,TreintaDos,Diametro,Interseccion,Puente}.txt > "$tmp/Lean.txt"
if grep -q 'sorryAx' "$tmp/Lean.txt"; then exit 1; fi
diff -u Lean.txt "$tmp/Lean.txt"
python3 cubos.py |tee "$tmp/cubos.txt"
diff -u cubos.txt "$tmp/cubos.txt"
g++ -std=c++17 -O3 -Wall -Wextra -Werror -ftrapv contraste.cpp -o "$tmp/contraste"
"$tmp/contraste" |tee "$tmp/contraste.txt"
diff -u contraste.txt "$tmp/contraste.txt"
echo 'Nota R comprobada.'
