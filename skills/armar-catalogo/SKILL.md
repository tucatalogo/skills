---
name: armar-catalogo
description: Arma el catálogo o la página de un negocio para Tu Catálogo (tucatalogo.co) como un JSON listo para pegar en tucatalogo.co/arma-tu-catalogo — banner, productos con precio y botones para pedir por WhatsApp. Úsala cuando pidan armar, diseñar o proponer el catálogo, link en bio o tienda de un negocio con Tu Catálogo.
---

# Armar un catálogo para Tu Catálogo

Es la página a la que llega un cliente desde Instagram, TikTok o WhatsApp:
tiene que ver rápido qué vende el negocio, cuánto cuesta y cómo pedirlo.
Nada de adornos ni textos largos.

## Pasos

1. Pregunta lo que falte, **de a una pregunta**: qué vende, sus productos
   o servicios con precio, su WhatsApp y sus redes.
2. Si no tiene fotos, usa imágenes de
   https://tucatalogo.co/banco-imagenes-arma-catalog o deja una URL clara
   para cambiarla.
3. Devuelve **solo un JSON válido**, sin comentarios, con la forma de
   abajo.
4. Dile que lo pegue en https://tucatalogo.co/arma-tu-catalogo para verlo.
   Si hay un error, la página marca la línea: corrígelo y devuélvelo
   completo.
5. Si le gusta, lo crea de verdad en
   https://portal.tucatalogo.co/login?source=github

Ejemplos reales en [references/ejemplos/](references/ejemplos/):
`rodri-burger.json`, `pixel-hilo.json` y `static-boom.json` (tienda,
`catalog`) y `valentina.json` (página con bloques, `segments`).

## Forma del JSON

```json
{
  "businessName": "texto, máx. 120",
  "businessDescription": "texto, máx. 500 (opcional)",
  "logoIconUrl": "https://... (opcional)",
  "whatsappNumber": "solo dígitos con indicativo, ej. 573001234567 (opcional)",
  "socialNetworks": [{ "network": "instagram", "url": "https://..." }],
  "stackColors": { "primary": "#RRGGBB", "emphasis": "#RRGGBB", "text": "#RRGGBB", "background": "#RRGGBB" },
  "displayMode": "segments | catalog | feed | mix (opcional, por defecto segments)",
  "segments": [ "...bloques en el orden en que se ven..." ],
  "products": [ "...productos de la tienda (solo con catalog o mix)..." ]
}
```

Cómo se ve según `displayMode`:

- `segments`: solo bloques. Es el más completo.
- `catalog`: hasta 2 bloques (solo botones o banners pequeños v1, v2, v3 u
  v8) y debajo la tienda con todos los productos de `products`.
- `feed`: hasta 2 bloques de botones o banners pequeños, sin tienda.
- `mix`: dos pestañas, Inicio (los bloques) y Tienda (los productos).

Si el negocio vende varios productos, usa `catalog` o `mix`.

Cada producto de `products` (máximo 50):
`{ "name": "máx. 120", "price": 50000, "priceOffer": 45000, "url": "https://... (opcional)", "imageUrl": "https://..." }`

Redes permitidas: instagram, tiktok, facebook, whatsapp, youtube, x,
linkedin, twitch, pinterest, threads.

## Bloques permitidos

No inventes otros ni agregues campos.

1. **Banner** (fotos grandes, arriba de todo):
   `{ "type": "plain_banner", "style": "v1" a "v12", "links": [{ "title": "máx. 120", "url": "https://... (opcional)", "imageUrl": "https://..." }] }`
2. **Productos** (carrusel con foto y precio, máximo 12 por bloque,
   `priceOffer` opcional):
   `{ "type": "plain_product", "style": "v1" a "v5", "products": [{ "name": "máx. 120", "price": 50000, "priceOffer": 45000, "url": "https://... (opcional)", "imageUrl": "https://..." }] }`
3. **Botones / enlaces**:
   `{ "type": "plain_link", "style": "block" o "grid", "links": [{ "title": "máx. 120", "url": "https://...", "imageUrl": "https://... (opcional)" }] }`
4. **Texto**:
   `{ "type": "plain_text", "style": "titleText" | "titleCentered" | "titleImage", "title": "máx. 200", "text": "máx. 2000", "imageUrl": "https://... (solo con titleImage)" }`
5. **Testimonios**:
   `{ "type": "plain_testimonials", "style": "carousel", "items": [{ "name": "máx. 120", "quote": "máx. 500", "imageUrl": "https://... (opcional)" }] }`
6. **Buscador**:
   `{ "type": "search", "style": "1", "title": "máx. 200 (opcional)", "placeholder": "máx. 120 (opcional)" }`
7. **Separador o espacio**:
   `{ "type": "divider", "style": "line" o "space", "size": "sm" | "md" | "lg" }`
8. **Video o publicación** de YouTube, TikTok o Instagram:
   `{ "type": "media", "style": "embed", "mediaType": "youtube" | "tiktok" | "instagram", "displayMode": "single", "link": "https://..." }`
9. **Texto con formato** (markdown):
   `{ "type": "markdown", "content": "..." }`

## Reglas

- Todas las URLs empiezan por `https://`.
- Máximo 20 bloques y 20 elementos por bloque.
- El buscador solo va con `segments` o `mix`.
- No inventes testimonios: si no te dan ninguno, no pongas ese bloque.
- Orden recomendado: banner, productos, botones para pedir por WhatsApp.
- Textos cortos, en español de Colombia, tuteando al cliente.
