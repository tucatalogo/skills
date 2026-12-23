#!/usr/bin/env bash
# Llama la API publica de Tu Catalogo con la api key de tu negocio.
#
# Uso:
#   tc-api.sh GET    /api/api-keys/me                 # probar la conexion
#   tc-api.sh GET    /api/lines
#   tc-api.sh PATCH  /api/lines/<slug> '{"name":"Nuevo nombre"}' --yes
#   tc-api.sh negocios                                # negocios configurados
#
# Todo lo que no sea GET cambia datos reales de tu negocio: exige --yes al
# final para que no salga por accidente.
#
# Credenciales: copia el CSV que descargas del portal, sin editarlo, a
# credentials/ (cualquier nombre terminado en .csv). Trae el id del negocio,
# la api key, la URL de la API y el nombre del negocio. Puedes tener varios:
# con mas de uno, elige con TUCATALOGO_NEGOCIO=<parte del nombre>.
#
# Variables opcionales (en el entorno o en un .env donde lo corres):
#   TUCATALOGO_NEGOCIO      Cual negocio usar si hay varios CSV
#   TUCATALOGO_CREDENTIALS  Usar solo este CSV
#   TUCATALOGO_TENANT_ID    Id del negocio, en vez del CSV (con la api key)
#   TUCATALOGO_API_KEY      Api key, en vez del CSV (con el id)
#   TUCATALOGO_API_URL      URL de la API si el CSV no la trae (CSV viejo).
#                           Por defecto https://api.tucatalogo.co
set -euo pipefail

if [ -f .env ]; then
  set -a
  # shellcheck disable=SC1091
  . ./.env
  set +a
fi

if [ $# -lt 1 ] || { [ "$1" != "negocios" ] && [ $# -lt 2 ]; }; then
  sed -n '2,24p' "$0" | sed 's/^# \{0,1\}//'
  exit 1
fi

DEFAULT_API_URL="https://api.tucatalogo.co"

# Minusculas y sin tildes, para comparar nombres de negocio.
normalize() {
  printf '%s' "$1" |
    sed -e 's/[áÁàÀäÄ]/a/g' -e 's/[éÉèÈëË]/e/g' -e 's/[íÍìÌïÏ]/i/g' \
        -e 's/[óÓòÒöÖ]/o/g' -e 's/[úÚùÙüÜ]/u/g' -e 's/[ñÑ]/n/g' |
    tr '[:upper:]' '[:lower:]'
}

# Lee la fila de datos de un CSV del portal en C_TENANT, C_KEY, C_URL y
# C_NAME. El CSV viejo (tenantId,apiKey) deja C_URL y C_NAME vacios.
# tenantName va de ultimo: si trae comas, se quedan en C_NAME.
read_csv() {
  C_TENANT="" C_KEY="" C_URL="" C_NAME=""
  IFS=, read -r C_TENANT C_KEY C_URL C_NAME < <(sed -n '2p' "$1" | tr -d '\r') || true
  if [ "${C_NAME#\"}" != "$C_NAME" ]; then
    C_NAME="${C_NAME#\"}"
    C_NAME="${C_NAME%\"}"
    C_NAME="${C_NAME//\"\"/\"}"
  fi
  C_URL="${C_URL%/}"
}

display_name() {
  if [ -n "$C_NAME" ]; then printf '%s' "$C_NAME"; else basename "$1" .csv; fi
}

CSV_FILES=()
if [ -n "${TUCATALOGO_CREDENTIALS:-}" ]; then
  [ -f "$TUCATALOGO_CREDENTIALS" ] || {
    echo "No existe $TUCATALOGO_CREDENTIALS" >&2
    exit 1
  }
  CSV_FILES=("$TUCATALOGO_CREDENTIALS")
else
  for f in credentials/*.csv; do
    [ -f "$f" ] && CSV_FILES+=("$f")
  done
fi

list_negocios() {
  local f
  for f in ${CSV_FILES[@]+"${CSV_FILES[@]}"}; do
    read_csv "$f"
    printf '  %s  (%s, %s)\n' "$(display_name "$f")" "$f" "${C_URL:-sin URL en el CSV}"
  done
}

if [ "$1" = "negocios" ]; then
  if [ ${#CSV_FILES[@]} -eq 0 ]; then
    echo "No hay CSV en credentials/." >&2
    exit 1
  fi
  echo "Negocios configurados:"
  list_negocios
  exit 0
fi

METHOD="$(echo "$1" | tr '[:lower:]' '[:upper:]')"
URL_PATH="$2"
BODY="${3:-}"
CONFIRM="${4:-${3:-}}"
[ "$BODY" = "--yes" ] && BODY=""

TENANT_ID="" API_KEY="" API_URL=""

if [ -n "${TUCATALOGO_TENANT_ID:-}" ] && [ -n "${TUCATALOGO_API_KEY:-}" ]; then
  TENANT_ID="$TUCATALOGO_TENANT_ID"
  API_KEY="$TUCATALOGO_API_KEY"
elif [ ${#CSV_FILES[@]} -eq 0 ]; then
  echo "Faltan credenciales: copia el CSV del portal a credentials/" >&2
  echo "(o define TUCATALOGO_TENANT_ID y TUCATALOGO_API_KEY)." >&2
  exit 1
else
  CHOSEN=""
  if [ ${#CSV_FILES[@]} -eq 1 ]; then
    CHOSEN="${CSV_FILES[0]}"
  elif [ -n "${TUCATALOGO_NEGOCIO:-}" ]; then
    NEEDLE="$(normalize "$TUCATALOGO_NEGOCIO")"
    MATCHES=0
    for f in "${CSV_FILES[@]}"; do
      read_csv "$f"
      HAYSTACK="$(normalize "$C_NAME $(basename "$f" .csv)")"
      case "$HAYSTACK" in
        *"$NEEDLE"*) CHOSEN="$f"; MATCHES=$((MATCHES + 1)) ;;
      esac
    done
    if [ "$MATCHES" -ne 1 ]; then
      if [ "$MATCHES" -eq 0 ]; then
        echo "Ningun negocio coincide con \"$TUCATALOGO_NEGOCIO\"." >&2
      else
        echo "Varios negocios coinciden con \"$TUCATALOGO_NEGOCIO\"." >&2
      fi
      CHOSEN=""
    fi
  else
    echo "Hay varios negocios configurados: elige uno con TUCATALOGO_NEGOCIO=<nombre>." >&2
  fi
  if [ -z "$CHOSEN" ]; then
    echo "Negocios disponibles:" >&2
    list_negocios >&2
    exit 1
  fi
  read_csv "$CHOSEN"
  TENANT_ID="$C_TENANT"
  API_KEY="$C_KEY"
  API_URL="$C_URL"
  if [ -z "$TENANT_ID" ] || [ -z "$API_KEY" ]; then
    echo "El CSV $CHOSEN no trae tenantId y apiKey en la segunda linea." >&2
    exit 1
  fi
fi

# La URL del CSV manda (y debe ser https); la variable solo cubre CSV viejos
# sin apiUrl.
if [ -n "$API_URL" ]; then
  case "$API_URL" in
    https://*) ;;
    *) echo "La URL del CSV debe empezar por https:// ($API_URL)" >&2; exit 1 ;;
  esac
fi
API_URL="${API_URL:-${TUCATALOGO_API_URL:-$DEFAULT_API_URL}}"
API_URL="${API_URL%/}"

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
