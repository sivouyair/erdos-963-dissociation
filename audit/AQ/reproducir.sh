#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
base=$PWD
sha256sum -c SHA256SUMS
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
cp *.cpp *.py correr.sh casos_U.tsv doce_U.txt minimo "$tmp"
cd "$tmp"
python3 -B testigos.py > control
diff "$base/testigos.ref" control
diff "$base/testigos.tsv" testigos.tsv
cat control
case "${1:-}" in
 --rapido) echo 'Solo testigos, intervalos y modelos';exit 0;;
 --anterior) cp -r "$base/antecedente" .; cd antecedente
  g++ -std=c++17 -DTARGET=12 -O3 -ftrapv directo.cpp -o directo
  ./directo > nuevo.txt 2>nuevo.log
  cmp nuevo.txt doce.txt
  cmp doce.log nuevo.log
  cmp doce.txt "$base/doce_U.txt"
  python3 -B pares.py > resultado
  tail -2 resultado
  python3 -B exportar.py
  cmp casos_U.tsv "$base/casos_U.tsv"
  echo 'Ruta U comprobada'; exit 0;;
 --ambos|'') ;;
 *) exit 2;;
esac
bash correr.sh >log 2>&1 || { cat log;exit 1; }
diff "$base/directo.ref" log
diff "$base/minimo" minimo
cat log
if [[ ${1:-} == --ambos ]];then
 bash correr.sh --inverso >log2 2>&1 || { cat log2;exit 1; }
 diff "$base/inverso.ref" log2
 diff "$base/minimo" minimo
 cat log2
fi
echo 'Control de AQ completo'
