#!/usr/bin/env bash
# Consulta la wiki de Tu Catalogo (la misma que se ve en el portal).
#
# Uso:
#   wiki.sh              # indice: slug | titulo | categoria | resumen | modos
#   wiki.sh <slug>       # tema completo en Markdown
#
# Portal (variables de entorno, o un .env donde lo corres):
#   TUCATALOGO_PORTAL_URL  Por defecto https://portal.tucatalogo.co, o la de
#                          TUCATALOGO_API_URL con portal. en vez de api.
set -euo pipefail

if [ -f .env ]; then
  set -a
  # shellcheck disable=SC1091
  . ./.env
  set +a
fi

PORTAL_URL="${TUCATALOGO_PORTAL_URL:-}"
if [ -z "$PORTAL_URL" ] && [ -n "${TUCATALOGO_API_URL:-}" ]; then
  PORTAL_URL="${TUCATALOGO_API_URL/:\/\/api./://portal.}"
fi
PORTAL_URL="${PORTAL_URL:-https://portal.tucatalogo.co}"
PORTAL_URL="${PORTAL_URL%/}"

fetch() {
  curl -sS -f "$1" || {
    echo "No se pudo leer $1" >&2
    return 1
  }
}

if [ $# -ge 1 ]; then
  SLUG="$1"
  case "$SLUG" in
    *[!a-z0-9-]*|"") echo "Slug invalido: $SLUG" >&2; exit 1 ;;
  esac
  TOPIC="$(fetch "$PORTAL_URL/wiki-content/$SLUG.md")" || exit 1
  # El portal responde su pagina (HTML) cuando el archivo no existe.
  case "$TOPIC" in
    "<"*|*"<!DOCTYPE"*|*"<html"*)
      echo "No existe el tema \"$SLUG\". Corre wiki.sh sin argumentos para ver los temas." >&2
      exit 1 ;;
  esac
  printf '%s\n' "$TOPIC"
  exit 0
fi

INDEX="$(fetch "$PORTAL_URL/wiki-content/index.json")" || INDEX=""
case "$INDEX" in
  "{"*) ;;
  *)
    echo "Ese portal todavia no publica el indice de la wiki." >&2
    echo "Abre $PORTAL_URL/wiki para ver los temas y pasa el slug a este script." >&2
    exit 1 ;;
esac

if command -v python3 >/dev/null 2>&1; then
  printf '%s' "$INDEX" | python3 -c '
import json, sys
for t in json.load(sys.stdin)["topics"]:
    print(" | ".join([t["slug"], t["title"], t["category"], t["summary"], ",".join(t["modes"])]))
'
elif command -v node >/dev/null 2>&1; then
  printf '%s' "$INDEX" | node -e '
let s = ""; process.stdin.on("data", (d) => (s += d)).on("end", () => {
  for (const t of JSON.parse(s).topics)
    console.log([t.slug, t.title, t.category, t.summary, t.modes.join(",")].join(" | "));
});'
else
  printf '%s\n' "$INDEX"
fi
