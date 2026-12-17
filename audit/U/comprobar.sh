#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
if (( $#>1 )) || [[ ${1:-} != "" && ${1:-} != --rapido ]]; then
  echo "Uso: bash comprobar.sh [--rapido]" >&2
  exit 2
fi
sha256sum -c SHA256SUMS
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
if [[ ${1:-} != --rapido ]]; then
  for name in once doce;do
    n=11
    if [[ $name == doce ]];then n=12;fi
    g++ -O3 -Wall -std=c++17 -DTARGET="$n" -ftrapv directo.cpp -o "$tmp/directo"
    "$tmp/directo" > "$tmp/$name.txt" 2> "$tmp/$name.log"
    cmp "$name.txt" "$tmp/$name.txt"
    diff -u "$name.log" "$tmp/$name.log"
  done
fi
for p in controles ciclo;do
  python3 "$p.py" | tee "$tmp/$p.txt"
  diff -u "$p.txt" "$tmp/$p.txt"
done
g++ -Wall -O3 -std=c++17 -fsanitize=undefined -fno-sanitize-recover=all contraste.cpp -o "$tmp/contraste"
"$tmp/contraste" |tee "$tmp/contraste.txt"
diff -u contraste.txt "$tmp/contraste.txt"
if [[ ${1:-} == --rapido ]];then
 echo 'Control breve de U completo. Faltan la generación de referencias y las pruebas locales y de parejas.'
 exit 0
fi
python3 localU.py |tee "$tmp/localU.txt"
diff -u localU.txt "$tmp/localU.txt"
python3 pares.py > "$tmp/pares.txt"
tail -n 2 "$tmp/pares.txt"
diff -u <(tail -n 2 pares.txt) <(tail -n 2 "$tmp/pares.txt")
echo 'Cálculos de la nota U comprobados. Las premisas de S y T se revisan por separado.'
