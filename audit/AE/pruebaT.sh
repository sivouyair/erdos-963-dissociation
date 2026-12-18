#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/T"
root=$PWD
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 control.py
(cd S && python3 -E contraste.py) |diff -u S/contraste.txt -
(
cd "$tmp"
python3 "$root/impares/clasificar.py" >salida.txt
diff -u "$root/impares/salida.txt" salida.txt
cmp casos.txt "$root/impares/casos.txt"
rm casos.txt
echo "Primer recorrido de T correcto"
python3 "$root/impares/clasificar.py" --inverso >inverso.txt
diff -u "$root/impares/inverso.txt" inverso.txt
cmp casos.txt "$root/impares/casos.txt"
echo "Recorrido inverso de T correcto"
python3 "$root/impares/quince.py" >quince.txt
diff -u "$root/impares/quince.txt" quince.txt
echo "Quince impares comprobados"
)
