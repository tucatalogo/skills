# Editar la página del catálogo

## De qué página se habla

"El catálogo" es la página que se arma con bloques en el portal. Su
dirección viene en `catalogUrl`, en la respuesta de `GET /api/api-keys/me`:

| `operationMode` | Tipo de negocio | `catalogUrl` |
|---|---|---|
| `multi-tenant` | Tu Catálogo | `https://tunegocio.tucatalogo.co` |
| `ecommerce-pro` | Ecommerce a la medida | `https://tutienda.com/go` |

Si la respuesta trae `operationMode` pero no `catalogUrl`, ese negocio no
tiene página de catálogo. Si no trae ninguno de los dos, la plataforma está en
una versión anterior: guíate por la URL de la API (`tc-api.sh negocios`).
`https://api.tucatalogo.co` es Tu Catálogo; cualquier otra, un ecommerce a la
medida, y su catálogo es `/go` del dominio.

En un ecommerce a la medida, "el catálogo" es **siempre `/go`**, nunca la
página de inicio del dominio: el inicio no se edita por la API. Al hablar con
el usuario, nombra la dirección completa ("la página titin.com.co/go"). Si te
pide cambiar el inicio, dile que por aquí no se puede.

## Rutas

- `GET /api/catalog`: la página actual. `displayMode` es el modo, `segments`
  son los bloques, en orden, y `businessDescription` es la descripción del
  negocio.
- `PATCH /api/catalog/display-mode` con `{"displayMode":"segments"}`: cambia
  el modo.
- `PUT /api/catalog/segments` con `{"segments":[...]}`: guarda los bloques.
- `PATCH /api/settings/branding` con `{"businessDescription":"..."}`: cambia
  la descripción.

Permisos que debe tener la api key: `page:GetCatalog`,
`catalog:UpdateDisplayMode`, `catalog:UpdateSegments` y, para la descripción,
`tenant:UpdateBrandingSettings`. En Tu Catálogo, cambiar
a un modo distinto de `feed` pide además su permiso
`feature:ActivateDisplayMode…`, que depende del plan. Revísalos con
`GET /api/api-keys/me`. Los permisos de una api key no se cambian: si faltan,
el usuario crea otra.

Si `GET /api/catalog` responde 404, esa plataforma todavía no tiene estas
rutas: el cambio se hace en el portal, en **Mi catálogo → Editor de catálogo**.

## Descripción del negocio

Es el texto del encabezado de la página. También es la descripción que la
página le da a Google. Máximo 500 caracteres; lo mejor son una o dos líneas.

- Es lo único que esa ruta acepta: el nombre, el logo, las redes y el
  WhatsApp se cambian en el portal, en **Mi catálogo → Perfil del negocio**.
- No queda en el historial de versiones. Antes de cambiarla, muéstrale al
  usuario el texto actual: es la única forma de devolverla.
- Si la ruta responde 404, esa plataforma todavía no la tiene: el cambio se
  hace en el portal, en el mismo lugar.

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

Cada cambio de modo o de bloques guarda la versión anterior. Se recupera en el portal, en
**Mi catálogo → Editor de catálogo → Historial de versiones**.
