#!/usr/bin/env bash
# Llama la API publica de Tu Catalogo con la api key de tu negocio.
#
# Uso:
#   tc-api.sh GET    /api/api-keys/me                 # probar la conexion
#   tc-api.sh GET    /api/lines
#   tc-api.sh PATCH  /api/lines/<slug> '{"name":"Nuevo nombre"}' --yes
#
# Todo lo que no sea GET cambia datos reales de tu negocio: exige --yes al
# final para que no salga por accidente.
#
# Configuracion (variables de entorno, o un archivo .env en la carpeta donde
# lo corres):
#   TUCATALOGO_API_URL      URL base de la API. Por defecto https://api.tucatalogo.co
#   TUCATALOGO_TENANT_ID    Id de tu negocio (header X-Tenant-Id)
#   TUCATALOGO_API_KEY      Tu api key (header X-Api-Key)
#   TUCATALOGO_CREDENTIALS  CSV descargado del portal (tenantId,apiKey).
#                           Por defecto credentials/api-key.csv. Solo se usa
#                           si faltan TUCATALOGO_TENANT_ID o TUCATALOGO_API_KEY.
set -euo pipefail

if [ -f .env ]; then
  set -a
  # shellcheck disable=SC1091
  . ./.env
  set +a
fi

if [ $# -lt 2 ]; then
  sed -n '2,19p' "$0" | sed 's/^# \{0,1\}//'
  exit 1
fi

METHOD="$(echo "$1" | tr '[:lower:]' '[:upper:]')"
URL_PATH="$2"
BODY="${3:-}"
CONFIRM="${4:-${3:-}}"
[ "$BODY" = "--yes" ] && BODY=""

API_URL="${TUCATALOGO_API_URL:-https://api.tucatalogo.co}"
API_URL="${API_URL%/}"
TENANT_ID="${TUCATALOGO_TENANT_ID:-}"
API_KEY="${TUCATALOGO_API_KEY:-}"
CREDENTIALS="${TUCATALOGO_CREDENTIALS:-credentials/api-key.csv}"

if { [ -z "$TENANT_ID" ] || [ -z "$API_KEY" ]; } && [ -f "$CREDENTIALS" ]; then
  # Segunda linea del CSV (la primera es el encabezado), sin \r de Windows
  IFS=, read -r CSV_TENANT CSV_KEY < <(sed -n '2p' "$CREDENTIALS" | tr -d '\r') || true
  TENANT_ID="${TENANT_ID:-$CSV_TENANT}"
  API_KEY="${API_KEY:-$CSV_KEY}"
fi

if [ -z "$TENANT_ID" ] || [ -z "$API_KEY" ]; then
  echo "Faltan credenciales: define TUCATALOGO_TENANT_ID y TUCATALOGO_API_KEY," >&2
  echo "o guarda el CSV del portal en $CREDENTIALS." >&2
  exit 1
fi

if [ "$METHOD" != "GET" ] && [ "$CONFIRM" != "--yes" ]; then
  echo "$METHOD $URL_PATH cambia datos reales de tu negocio: repite con --yes" >&2
  exit 1
fi

curl -sS -X "$METHOD" "$API_URL$URL_PATH" \
  -H "X-Tenant-Id: $TENANT_ID" \
  -H "X-Api-Key: $API_KEY" \
  -H "Content-Type: application/json" \
  ${BODY:+--data "$BODY"} \
  -w '\n[HTTP %{http_code}]\n'
