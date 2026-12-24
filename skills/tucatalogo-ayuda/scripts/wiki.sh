#!/usr/bin/env bash
# Consulta la wiki de tucatalogo.co. Es una sola wiki con dos indices: el de
# Tu Catalogo (tucatalogo.co/wiki) y el de ecommerce a la medida
# (tucatalogo.co/wiki/ecommerce-a-la-medida). Los temas son los mismos; cada
# indice dice cuales tiene y desde que plan.
#
# Uso:
#   wiki.sh            # indice: slug | titulo | categoria | Tu Catalogo | Ecommerce a la medida | resumen
#   wiki.sh <slug>     # tema completo en Markdown
#
# En las columnas de cada wiki: "todos" (todos los planes), "desde <plan>" o
# "-" (el tema no esta en esa wiki).
#
# TUCATALOGO_WIKI_URL cambia el sitio (por defecto https://tucatalogo.co).
set -euo pipefail

SITE_URL="${TUCATALOGO_WIKI_URL:-https://tucatalogo.co}"
SITE_URL="${SITE_URL%/}"

fetch() {
  curl -sS -f "$1" 2>/dev/null
}

if [ $# -ge 1 ]; then
  SLUG="$1"
  case "$SLUG" in
    *[!a-z0-9-]*|"") echo "Slug invalido: $SLUG" >&2; exit 1 ;;
  esac
  TOPIC="$(fetch "$SITE_URL/wiki-content/$SLUG.md")" || TOPIC=""
  case "$TOPIC" in
    ""|"<"*|*"<!DOCTYPE"*|*"<html"*)
      echo "No existe el tema \"$SLUG\". Corre wiki.sh sin argumentos para ver los temas." >&2
      exit 1 ;;
  esac
  printf '%s\n' "$TOPIC"
  exit 0
fi

INDEX="$(fetch "$SITE_URL/wiki-content/index.json")" || INDEX=""
case "$INDEX" in
  "{"*) ;;
  *)
    echo "No se pudo leer el indice de la wiki ($SITE_URL/wiki-content/index.json)." >&2
    echo "Abre $SITE_URL/wiki para ver los temas y pasa el slug a este script." >&2
    exit 1 ;;
esac

if command -v python3 >/dev/null 2>&1; then
  printf '%s' "$INDEX" | python3 -c '
import json, sys
wikis = json.load(sys.stdin)["wikis"]
by_code = {w["code"]: {t["slug"]: t for t in w["topics"]} for w in wikis}
order, seen = [], set()
for w in wikis:
    for t in w["topics"]:
        if t["slug"] not in seen:
            seen.add(t["slug"]); order.append(t)
def label(code, slug):
    t = by_code.get(code, {}).get(slug)
    if not t: return "-"
    return "desde " + t["desde"] if t.get("desde") else "todos"
for t in order:
    print(" | ".join([t["slug"], t["title"], t["category"],
        label("tucatalogo", t["slug"]), label("ecommerce-a-la-medida", t["slug"]), t["summary"]]))
'
elif command -v node >/dev/null 2>&1; then
  printf '%s' "$INDEX" | node -e '
let s = ""; process.stdin.on("data", (d) => (s += d)).on("end", () => {
  const wikis = JSON.parse(s).wikis;
  const byCode = Object.fromEntries(wikis.map((w) => [w.code, Object.fromEntries(w.topics.map((t) => [t.slug, t]))]));
  const order = new Map();
  wikis.forEach((w) => w.topics.forEach((t) => order.has(t.slug) || order.set(t.slug, t)));
  const label = (code, slug) => { const t = (byCode[code] || {})[slug]; return !t ? "-" : t.desde ? "desde " + t.desde : "todos"; };
  for (const t of order.values())
    console.log([t.slug, t.title, t.category, label("tucatalogo", t.slug), label("ecommerce-a-la-medida", t.slug), t.summary].join(" | "));
});'
else
  printf '%s\n' "$INDEX"
fi
