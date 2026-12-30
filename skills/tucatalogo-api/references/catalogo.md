# Editar la página del catálogo

## De qué página se habla

"El catálogo" es la página que se arma con bloques en el portal. Su
dirección depende de la URL de la API del negocio (`tc-api.sh negocios`):

| URL de la API | Tipo de negocio | Página del catálogo |
|---|---|---|
| `https://api.tucatalogo.co` | Tu Catálogo | `https://<tenantSlug>.tucatalogo.co` |
| Cualquier otra (`https://api.tutienda.com`) | Ecommerce a la medida | `https://tutienda.com/go` |

En un ecommerce a la medida, "el catálogo" es **siempre `/go`**, nunca la
página de inicio del dominio: el inicio no se edita por la API. Al hablar con
el usuario, nombra la dirección completa ("la página titin.com.co/go"). Si te
pide cambiar el inicio, dile que por aquí no se puede.

`tenantSlug` viene en la respuesta de `GET /api/catalog`.

## Rutas

- `GET /api/catalog`: la página actual. `displayMode` es el modo y `segments`
  son los bloques, en orden.
- `PATCH /api/catalog/display-mode` con `{"displayMode":"segments"}`: cambia
  el modo.
- `PUT /api/catalog/segments` con `{"segments":[...]}`: guarda los bloques.

Permisos que debe tener la api key: `page:GetCatalog`,
`catalog:UpdateDisplayMode` y `catalog:UpdateSegments`. En Tu Catálogo, cambiar
a un modo distinto de `feed` pide además su permiso
`feature:ActivateDisplayMode…`, que depende del plan. Revísalos con
`GET /api/api-keys/me`. Los permisos de una api key no se cambian: si faltan,
el usuario crea otra.

Si `GET /api/catalog` responde 404, esa plataforma todavía no tiene estas
rutas: el cambio se hace en el portal, en **Mi catálogo → Editor de catálogo**.

## Modos

| `displayMode` | Qué muestra | Bloques |
|---|---|---|
| `feed` | Solo enlaces | Máximo 2: enlaces o banners pequeños (`v1`, `v2`, `v3`, `v8`) |
| `catalog` | Enlaces arriba y todos los productos debajo | Igual que `feed` |
| `segments` | Solo los bloques | Cualquiera |
| `mix` | Dos pestañas: bloques y productos | Cualquiera |

Un carrusel de productos solo cabe en `segments` o `mix`.

**Cuidado:** pasar de `segments` o `mix` a `feed` o `catalog` quita los
bloques y deja uno solo con los enlaces del negocio. Avísalo antes de pedir
la confirmación.

## Guardar bloques

1. Lee `GET /api/catalog` y parte de sus `segments`.
2. Convierte cada bloque a la forma en que se guarda. No reenvíes la respuesta
   tal cual: se rechaza.

   | `type` | Lees | Envías |
   |---|---|---|
   | `productsCarousel` | `products: [{ id, ... }]` | `productIds: [id, ...]` |
   | `links`, `banners` | `links: [{ id, ... }]` | `linkIds: [id, ...]` |
   | `lines` | `lines: [{ slug, ... }]` | `lineSlugs: [slug, ...]` |
   | `text` | `imageUrl`, `imageId` | `imageId` (solo con `titleImage`) |
   | `testimonials` | `items[].imageUrl`, `items[].imageId` | `items[].imageId` |
   | Los demás, incluidos los `plain_*` | — | Igual a como se lee |

   Quita los campos vacíos o en `null`.
3. Haz el cambio. Los bloques que ya existían conservan su `id` y su `type`;
   los nuevos van sin `id`.
4. Muestra cómo queda la página, bloque por bloque, y pide confirmación.
5. Envía **la lista completa**: `PUT` reemplaza todo, así que un bloque que no
   envíes se borra de la página.
6. Vuelve a leer `GET /api/catalog` y confirma que quedó bien.

Ejemplo de un título con su carrusel de productos reales:

```json
{
  "segments": [
    { "type": "text", "style": "titleText", "title": "Buzos navideños" },
    { "type": "productsCarousel", "style": "v3", "productIds": [356, 412] }
  ]
}
```

Los campos de cada tipo de bloque están en `GET /api/docs.json`. Para enlaces
o banners nuevos usa `plain_link` y `plain_banner`, que llevan el título, la
URL y la imagen en el mismo bloque: la API no crea enlaces personalizados.
Para productos del negocio usa `productsCarousel`, no `plain_product`: así el
precio y la foto se actualizan solos.

Las imágenes de los `plain_*` deben estar ya subidas a la plataforma del
negocio; las de otros sitios se rechazan.

## Devolver un cambio

Cada cambio guarda la versión anterior. Se recupera en el portal, en
**Mi catálogo → Editor de catálogo → Historial de versiones**.
