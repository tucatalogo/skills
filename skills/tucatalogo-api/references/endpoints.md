# Endpoints de la API

Resumen de `GET /api/docs.json` (el contrato completo, con cuerpos y
respuestas). Si algo no cuadra, consulta ese archivo: manda sobre esta lista.

Todas las rutas van con los headers `X-Tenant-Id` y `X-Api-Key`.

## Productos

- `GET /api/products`
- `POST /api/products`
- `GET /api/products/all`
- `GET /api/products/barcode/{barcode}`
- `GET /api/products/{id}`
- `PATCH /api/products/{id}`
- `DELETE /api/products/{id}`
- `PUT /api/products/{id}/collections`
- `DELETE /api/products/{id}/definitive`
- `PUT /api/products/{id}/line`
- `PATCH /api/products/{id}/multiple-references`
- `PUT /api/products/{id}/prices`
- `PUT /api/products/{id}/publish`

## Referencias

- `POST /api/references`
- `GET /api/references/highlight` (solo ecommerce a la medida)
- `PUT /api/references/highlight` (solo ecommerce a la medida; reemplaza la lista
  completa: envía todas las referencias que deben quedar destacadas)

## Líneas

- `GET /api/lines`
- `POST /api/lines`
- `GET /api/lines/all`
- `GET /api/lines/highlight` (solo ecommerce a la medida)
- `PUT /api/lines/highlight` (solo ecommerce a la medida)
- `PUT /api/lines/massive/weights`
- `GET /api/lines/{slug}`
- `PATCH /api/lines/{slug}`
- `DELETE /api/lines/{slug}`
- `PUT /api/lines/{slug}/brands`
- `PUT /api/lines/{slug}/collections`
- `PATCH /api/lines/{slug}/filters`
- `PUT /api/lines/{slug}/publish`

## Colecciones

- `GET /api/collections`
- `POST /api/collections`
- `GET /api/collections/all`
- `GET /api/collections/highlight` (solo ecommerce a la medida)
- `PUT /api/collections/highlight` (solo ecommerce a la medida)
- `PUT /api/collections/massive/weights`
- `GET /api/collections/{slug}`
- `PATCH /api/collections/{slug}`
- `DELETE /api/collections/{slug}`
- `PUT /api/collections/{slug}/publish`

## Blogs

- `GET /api/blogs`
- `POST /api/blogs`
- `PATCH /api/blogs/{slug}`
- `DELETE /api/blogs/{slug}`
- `PUT /api/blogs/{slug}/products`
- `PUT /api/blogs/{slug}/publish`

## Marcas

- `PUT /api/brands/{slug}/publish`

## Pedidos

- `GET /api/orders`
- `POST /api/orders`
- `GET /api/orders/all`
- `POST /api/orders/assign`
- `GET /api/orders/complete`
- `GET /api/orders/product`
- `GET /api/orders/references`
- `GET /api/orders/schedule`
- `GET /api/orders/{id}`
- `PATCH /api/orders/{id}`
- `DELETE /api/orders/{id}`
- `GET /api/orders/{id}/actions`
- `POST /api/orders/{id}/actions/advance`
- `POST /api/orders/{id}/actions/cancel`
- `POST /api/orders/{id}/actions/complete`
- `POST /api/orders/{id}/actions/payment`
- `POST /api/orders/{id}/actions/refund`
- `POST /api/orders/{id}/actions/revert`
- `PUT /api/orders/{id}/additional-configurations`

## Página del catálogo

La página que se arma con bloques: `<negocio>.tucatalogo.co` en Tu Catálogo y
`/go` del dominio propio en un ecommerce a la medida. Antes de usarlas, lee
[catalogo.md](catalogo.md).

- `GET /api/catalog`
- `PATCH /api/catalog` (diseño: modo, bloques, colores, encabezado, tarjetas y
  buscador)
- `PATCH /api/catalog/profile` (nombre, descripción, logos y redes)

## Api key

- `GET /api/api-keys/me`
