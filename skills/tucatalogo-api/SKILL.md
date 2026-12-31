---
name: tucatalogo-api
description: Lee y actualiza los datos de un negocio en Tu Catálogo (tucatalogo.co) con su API pública — productos, líneas, colecciones, blogs, pedidos y la página del catálogo (bloques, modo, colores, nombre, logos, redes y descripción del negocio; en un ecommerce a la medida es /go del dominio propio). Úsala cuando pidan consultar, crear, editar o revisar el catálogo de un negocio desde la IA, o cuando pregunten cómo sacar o configurar la api key.
---

# API de Tu Catálogo

Con esta skill trabajas sobre los datos reales de un negocio en Tu
Catálogo usando su api key.

## 1. Credenciales

Las credenciales son los CSV que el usuario descarga del portal y copia,
sin editar, a `credentials/` (cualquier nombre terminado en `.csv`). Cada
CSV trae el id del negocio, la api key, la URL de su API y el nombre del
negocio, así que no hace falta configurar nada más.

Antes de la primera llamada corre `tc-api.sh negocios`:

- **Ninguno**: no pidas la api key pegada en el chat. Explica cómo sacarla
  con [references/credenciales.md](references/credenciales.md) y espera a
  que el usuario guarde el CSV.
- **Uno**: el script lo usa solo.
- **Varios**: usa el negocio que el usuario nombró ("edita algo en
  Titín") anteponiendo `TUCATALOGO_NEGOCIO=<nombre>` a cada llamada. Si no
  nombró ninguno, pregúntale cuál, mostrando la lista.

`tc-api.sh negocios` nunca muestra la llave. Tampoco abras ni imprimas los
CSV tú: el script los lee.

Las credenciales salen solo del CSV: el script no lee `.env` ni llaves en
variables de entorno. Si un CSV no trae la URL de la API, pide al usuario
crear una api key nueva y descargar su CSV.

## 2. Llamadas

Usa el script de esta skill, corriéndolo desde la carpeta de trabajo del
usuario (ahí busca `credentials/`):

```bash
<carpeta-de-esta-skill>/scripts/tc-api.sh GET /api/api-keys/me
<carpeta-de-esta-skill>/scripts/tc-api.sh GET /api/lines
<carpeta-de-esta-skill>/scripts/tc-api.sh PATCH /api/lines/<slug> '{"name":"..."}' --yes
TUCATALOGO_NEGOCIO=titin <carpeta-de-esta-skill>/scripts/tc-api.sh GET /api/lines
```

Imprime la respuesta y al final `[HTTP <código>]`. Prueba primero con
`GET /api/api-keys/me`: dice qué permisos tiene la api key, el tipo de tienda
(`operationMode`) y la dirección de su catálogo (`catalogUrl`).

Las rutas están en [references/endpoints.md](references/endpoints.md).
Para cambiar la página del catálogo (bloques, modo, colores, logos, redes, descripción),
lee primero [references/catalogo.md](references/catalogo.md): en un ecommerce
a la medida esa página es `/go` del dominio propio, no su inicio.
Para los campos de cada cuerpo, consulta el contrato completo con
`GET /api/docs.json`.

## 3. Reglas

- **GET corre libre.** Todo lo demás (POST, PATCH, PUT, DELETE) cambia
  datos reales del negocio: muestra qué vas a cambiar y pide confirmación
  antes de pasar `--yes`. Para cambios en lote, confirma el lote completo
  con un resumen, no uno por uno.
- Antes de editar algo, léelo con GET: no sobrescribas campos que no te
  pidieron cambiar.
- Nunca imprimas, copies ni guardes la api key fuera de `credentials/`.
- Un 401 o 403 es un problema de la api key (vencida, revocada o de otro
  negocio): no reintentes, avisa al usuario.
- Textos para el cliente final: en español de Colombia, cortos y
  concretos.
