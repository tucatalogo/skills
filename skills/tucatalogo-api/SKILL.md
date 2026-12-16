---
name: tucatalogo-api
description: Lee y actualiza los datos de un negocio en Tu Catálogo (tucatalogo.co) con su API pública — productos, líneas, colecciones, blogs y pedidos. Úsala cuando pidan consultar, crear, editar o revisar el catálogo de un negocio desde la IA, o cuando pregunten cómo sacar o configurar la api key.
---

# API de Tu Catálogo

Con esta skill trabajas sobre los datos reales de un negocio en Tu
Catálogo usando su api key.

## 1. Credenciales

Antes de cualquier llamada, revisa que existan las credenciales:

- variables `TUCATALOGO_TENANT_ID` y `TUCATALOGO_API_KEY` (en el entorno o
  en un `.env` de la carpeta de trabajo), o
- el CSV del portal en `credentials/api-key.csv`.

Si no hay ninguna, no las pidas pegadas en el chat: explica cómo sacarlas
con [references/credenciales.md](references/credenciales.md) y espera a
que el usuario las guarde.

La API por defecto es `https://api.tucatalogo.co`. Si
`TUCATALOGO_API_URL` está definida, úsala: el negocio vive en otra
plataforma construida sobre Tu Catálogo y todo lo demás funciona igual.

## 2. Llamadas

Usa el script de esta skill, corriéndolo desde la carpeta de trabajo del
usuario (ahí busca el `.env` y `credentials/`):

```bash
<carpeta-de-esta-skill>/scripts/tc-api.sh GET /api/api-keys/me
<carpeta-de-esta-skill>/scripts/tc-api.sh GET /api/lines
<carpeta-de-esta-skill>/scripts/tc-api.sh PATCH /api/lines/<slug> '{"name":"..."}' --yes
```

Imprime la respuesta y al final `[HTTP <código>]`. Prueba primero con
`GET /api/api-keys/me`.

Las rutas están en [references/endpoints.md](references/endpoints.md).
Para los campos de cada cuerpo, consulta el contrato completo con
`GET /api/docs.json`.

## 3. Reglas

- **GET corre libre.** Todo lo demás (POST, PATCH, PUT, DELETE) cambia
  datos reales del negocio: muestra qué vas a cambiar y pide confirmación
  antes de pasar `--yes`. Para cambios en lote, confirma el lote completo
  con un resumen, no uno por uno.
- Antes de editar algo, léelo con GET: no sobrescribas campos que no te
  pidieron cambiar.
- Nunca imprimas, copies ni guardes la api key fuera de `credentials/` o
  `.env`.
- Un 401 o 403 es un problema de la api key (vencida, revocada o de otro
  negocio): no reintentes, avisa al usuario.
- Textos para el cliente final: en español de Colombia, cortos y
  concretos.
