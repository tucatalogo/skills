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

- `GET /api/catalog`: la página actual, con el diseño y el perfil.
- `PATCH /api/catalog`: guarda el **diseño**.
- `PATCH /api/catalog/profile`: guarda el **perfil del negocio**.

Los dos `PATCH` cambian solo los campos que envías, con los mismos nombres con
que se leen. Si usas los dos, espera la respuesta de uno antes de enviar el
otro: a la vez, uno puede deshacer lo que guardó el otro.

| Ruta | Campo | Qué es | Permiso de la api key |
|---|---|---|---|
| `/api/catalog` | `displayMode` | Modo de la página | `catalog:UpdateDisplayMode` |
| | `segments` | Bloques, en orden | `catalog:UpdateSegments` |
| | `stackColors` | Colores e imagen de fondo | `catalog:UpdateDesign` |
| | `headerDesign` | Estilo del encabezado | `catalog:UpdateDesign` |
| | `productItemDesign` | Estilo de las tarjetas de producto | `catalog:UpdateDesign` |
| | `showSearchBar` | Mostrar el buscador | `catalog:UpdateDesign` |
| `/api/catalog/profile` | `businessName` | Nombre del negocio | `tenant:UpdateBrandingSettings` |
| | `businessDescription` | Descripción | `tenant:UpdateBrandingSettings` |
| | `logoIconUrl`, `logoHorizontalUrl` | Logos | `tenant:UpdateBrandingSettings` |
| | `socialNetworks` | Redes | `tenant:UpdateBrandingSettings` |

Leer la página y guardar el diseño piden además `page:GetCatalog`. En Tu
Catálogo, cambiar a un modo distinto de `feed` pide su permiso
`feature:ActivateDisplayMode…`, que depende del plan. Revísalos con
`GET /api/api-keys/me`. Los permisos de una api key no se cambian: si faltan,
el usuario crea otra.

Si una ruta responde 404, esa plataforma todavía no la tiene: el cambio se
hace en el portal, en **Mi catálogo**.

## Diseño

- Si cambias varias cosas del diseño, envíalas en **un solo** `PATCH
  /api/catalog`: se guardan todas o ninguna, y queda una sola versión en el
  historial.
- `segments` reemplaza la lista completa (ver "Guardar bloques").
- `stackColors` cambia solo los colores que envías: `primary`, `secondary`,
  `emphasis`, `background`, `details`, `text` y `backgroundImageUrl`.
- Los valores de `headerDesign` y `productItemDesign` están en
  `GET /api/docs.json`.

## Perfil del negocio

- `businessName` también sale en los avisos de los pedidos, no solo en la
  página. Avísalo antes de cambiarlo.
- `businessDescription` es el texto del encabezado y la descripción que la
  página le da a Google. Máximo 500 caracteres; lo mejor son una o dos líneas.
- Los logos deben ser imágenes ya subidas a la plataforma; las de otros sitios
  se rechazan. `""` quita el logo.
- `socialNetworks` reemplaza la lista completa, en orden:
  `[{"network":"instagram","url":"https://instagram.com/tunegocio"}]`.
- El WhatsApp no se cambia por la API: se hace en el portal, en
  **Mi catálogo → Perfil del negocio**.
- El perfil no queda en el historial de versiones. Antes de cambiarlo,
  muéstrale al usuario lo que hay: es la única forma de devolverlo.

## Modos

| `displayMode` | Qué muestra | Bloques |
|---|---|---|
| `feed` | Solo enlaces | Máximo 2: enlaces o banners pequeños (`v1`, `v2`, `v3`, `v8`) |
| `catalog` | Enlaces arriba y todos los productos debajo | Igual que `feed` |
| `segments` | Solo los bloques | Cualquiera |
| `mix` | Dos pestañas: bloques y productos | Cualquiera |

Un carrusel de productos solo cabe en `segments` o `mix`.

**Cuidado:** pasar de `segments` o `mix` a `feed` o `catalog` quita los
bloques y deja uno solo con los enlaces del negocio, a menos que en el mismo
envío mandes los bloques nuevos. Avísalo antes de pedir la confirmación.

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
5. Envía **la lista completa** en `segments`: reemplaza todo, así que un bloque
   que no envíes se borra de la página.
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

Cada cambio del diseño guarda la versión anterior. Se recupera en el portal, en
**Mi catálogo → Editor de catálogo → Historial de versiones**.
