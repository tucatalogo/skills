# Endpoints de la API

Resumen de `GET /api/docs.json` (el contrato completo, con cuerpos y
respuestas). Si algo no cuadra, consulta ese archivo: manda sobre esta lista.

Todas las rutas van con los headers `X-Tenant-Id` y `X-Api-Key`.

## Productos

- `PUT /api/products/{id}/collections`
- `PUT /api/products/{id}/line`
- `PUT /api/products/{id}/files`
- `PUT /api/products/{id}/prices`
- `PATCH /api/products/{id}/multiple-references`
- `POST /api/products`
- `GET /api/products`
- `GET /api/products/all`
- `GET /api/products/barcode/{barcode}`
- `PATCH /api/products/{id}`
- `DELETE /api/products/{id}`
- `GET /api/products/{id}`
- `PUT /api/products/{id}/publish`
- `DELETE /api/products/{id}/definitive`

## Líneas

- `PUT /api/lines/massive/weights`
- `POST /api/lines`
- `GET /api/lines`
- `GET /api/lines/all`
- `PATCH /api/lines/{slug}`
- `GET /api/lines/{slug}`
- `DELETE /api/lines/{slug}`
- `PUT /api/lines/{slug}/brands`
- `PUT /api/lines/{slug}/collections`
- `PATCH /api/lines/{slug}/filters`

## Colecciones

- `PUT /api/collections/massive/weights`
- `POST /api/collections`
- `GET /api/collections`
- `GET /api/collections/all`
- `GET /api/collections/{slug}`
- `PATCH /api/collections/{slug}`
- `DELETE /api/collections/{slug}`

## Blogs

- `POST /api/blogs`
- `GET /api/blogs`
- `PATCH /api/blogs/{slug}`
- `DELETE /api/blogs/{slug}`
- `PUT /api/blogs/{slug}/publish`
- `PUT /api/blogs/{slug}/files`
- `PUT /api/blogs/{slug}/products`

## Pedidos

- `POST /api/orders`
- `GET /api/orders`
- `GET /api/orders/all`
- `GET /api/orders/references`
- `GET /api/orders/complete`
- `GET /api/orders/own`
- `GET /api/orders/schedule`
- `PATCH /api/orders/{id}`
- `DELETE /api/orders/{id}`
- `GET /api/orders/{id}`
- `PUT /api/orders/{id}/additional-configurations`
- `POST /api/orders/assign`
- `GET /api/orders/{id}/actions`
- `POST /api/orders/{id}/actions/advance`
- `POST /api/orders/{id}/actions/revert`
- `POST /api/orders/{id}/actions/complete`
- `POST /api/orders/{id}/actions/cancel`
- `POST /api/orders/{id}/actions/payment`
- `POST /api/orders/{id}/actions/refund`
- `GET /api/orders/product`
- `GET /api/orders/{merchantType}/{merchantId}/{id}`

## Referencias

- `POST /api/references`

## Api key

- `GET /api/api-keys/me`

