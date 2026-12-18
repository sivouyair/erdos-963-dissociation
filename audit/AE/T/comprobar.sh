#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
root=$PWD
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
if (( $#>1 )) || [[ ${1:-} != "" && ${1:-} != --rapido ]]; then
  echo "Uso: bash comprobar.sh [--rapido]" >&2
  exit 2
fi
sha256sum -c SHA256SUMS
lean --version | grep 'version 4.19.0,'
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
lean -DwarningAsError=true Cierre.lean | tee "$tmp/Cierre.txt"
diff -u Cierre.txt "$tmp/Cierre.txt"
python3 control.py
if [[ ${1:-} == --rapido ]]; then
  (cd S && python3 -E contraste.py) > "$tmp/contraste.txt"
  diff -u S/contraste.txt "$tmp/contraste.txt"
  (cd positivos && python3 certificados.py) > "$tmp/certificados.txt"
  diff -u positivos/certificados.txt "$tmp/certificados.txt"
  echo "Control rápido terminado, incluidos los 404 testigos. Se omitieron las búsquedas completas y la compilación de Lean de S."
  exit 0
fi
(
  cd "$tmp"
  python3 "$root/impares/clasificar.py" | tee salida.txt
  diff -u "$root/impares/salida.txt" salida.txt
  cmp casos.txt "$root/impares/casos.txt"
  rm casos.txt
  python3 "$root/impares/clasificar.py" --inverso | tee inverso.txt
  diff -u "$root/impares/inverso.txt" inverso.txt
  cmp casos.txt "$root/impares/casos.txt"
  python3 "$root/impares/quince.py" | tee quince.txt
  diff -u "$root/impares/quince.txt" quince.txt
)
bash S/comprobar.sh
bash positivos/comprobar.sh
echo 'Nota T comprobada.'
