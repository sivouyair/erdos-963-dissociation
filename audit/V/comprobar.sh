#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
if [[ $# -gt 1 || ( "${1:-}" != "" && "${1:-}" != "--rapido" ) ]]; then
  echo "Uso: bash comprobar.sh [--rapido]" >&2
  exit 2
fi
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
sha256sum -c SHA256SUMS
python3 -m zipfile -e Erdos963_NotaU.zip "$tmp/anexo"
for f in familias.py local.py once.txt doce.txt;do
  cmp "$f" "$tmp/anexo/Erdos963_NotaU/$f"
done
g++ -O3 -std=c++17 -Wall -fsanitize=undefined -fno-sanitize-recover=all ciclo.cpp -o "$tmp/ciclo"
"$tmp/ciclo" | tee "$tmp/ciclo.txt"
diff -u ciclo.txt "$tmp/ciclo.txt"
for name in algebra chicos tablas filtro contraste; do
 if [[ ${1:-} == --rapido && ( "$name" == filtro || "$name" == contraste ) ]]; then continue;fi
 python3 "$name.py" | tee "$tmp/$name.txt"
 diff -u "$name.txt" "$tmp/$name.txt"
done
if [[ ${1:-} == --rapido ]];then
 echo "Modo breve. Se omitieron filtro.py y contraste.py."
else
 echo "Cálculos de V reproducidos. Los anexos tienen pruebas separadas."
fi
