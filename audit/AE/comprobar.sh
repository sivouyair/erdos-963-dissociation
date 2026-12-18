#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
if (( $#>1 ));then exit 2;fi
sha256sum --quiet -c SHA256SUMS
case "${1:-}" in
 --breve)
   (cd T && python3 control.py && cd S && python3 contraste.py |diff -u contraste.txt -)
   (cd T/positivos && python3 certificados.py |diff -u certificados.txt -)
   bash U/comprobar.sh --rapido
   (cd V && python3 tablas.py |diff -u tablas.txt -)
   ;;
 --lean)
   bash T/comprobar.sh
   bash U/comprobar.sh
   bash V/comprobar.sh
   ;;
 "")
   bash pruebaT.sh
   bash T/positivos/comprobar.sh
   bash U/comprobar.sh
   bash V/comprobar.sh
   ;;
 *) echo 'Uso: bash comprobar.sh [--breve | --lean]' >&2;exit 2;;
esac
python3 verificar55.py |diff -u verificar55.txt -
python3 enlace.py |diff -u enlace.txt -
echo "Verificación finalizada para el modo solicitado ${1:-Python/C++ sin Lean}"
