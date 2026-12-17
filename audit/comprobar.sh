#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
if ! lean --version | grep -q 'version 4.19.0,'; then
 echo "Este paquete se ha comprobado con Lean 4.19.0." >&2
 exit 1
fi
export LEAN_PATH="$dir"
for p in Ciclo Recuento Control Enlace Coeficientes; do
 lean -DwarningAsError=true -o "$dir/$p.olean" "$p.lean" |tee "$dir/$p.log"
done
cat "$dir"/{Ciclo,Recuento,Control,Enlace,Coeficientes}.log >"$dir/lean.log"
if grep -q 'sorryAx' "$dir/lean.log"; then exit 1; fi
diff -u Lean.txt "$dir/lean.log"
python3 Local.py |tee "$dir/Local.txt"
diff -u Local.txt "$dir/Local.txt"
echo 'Comprobaciones de la nota O terminadas.'
