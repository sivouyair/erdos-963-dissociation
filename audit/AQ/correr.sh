#!/usr/bin/env bash
set -euo pipefail
flags=(-std=c++20 -O3 -fsanitize=signed-integer-overflow -fno-sanitize-recover=all)
if [[ ${1:-} == --inverso ]];then flags+=(-DINVERSO);fi
for m in ampliar normal cierre;do
 g++ "${flags[@]}" "$m.cpp" -o "$m"
done
./ampliar > familias
./normal < familias > normalizadas
python3 -B comparar.py normalizadas doce_U.txt
./cierre < minimo
echo 'Control de 23 terminado'
