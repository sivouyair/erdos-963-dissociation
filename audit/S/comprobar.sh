#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
sha256sum -c SHA256SUMS
lean --version | grep 'version 4.19.0,'
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export LEAN_PATH="$tmp"
for m in Hexagono Siete Trece Enlaces Criba; do
  lean -DwarningAsError=true -o "$tmp/$m.olean" "$m.lean" | tee "$tmp/$m.log"
done
cat "$tmp"/{Hexagono,Siete,Trece,Enlaces,Criba}.log > "$tmp/Lean.txt"
diff -u Lean.txt "$tmp/Lean.txt"
if grep -Eq 'sorryAx|ofReduceBool' "$tmp/Lean.txt"; then exit 1; fi
python3 -E contraste.py | tee "$tmp/contraste.txt"
diff -u contraste.txt "$tmp/contraste.txt"
echo 'Nota S comprobada.'
