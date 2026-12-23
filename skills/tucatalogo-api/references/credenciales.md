# Cómo sacar tu api key

La api key le da acceso a una IA o a otro sistema a los datos de tu
negocio: productos, líneas, colecciones, blogs y pedidos.

## Antes de empezar

- Tu plan debe incluir API (en Tu Catálogo, Pro o Premium). Si no lo
  incluye, el portal te muestra el botón **Ver planes**.
- La api key tiene los mismos permisos que el usuario que la crea. Si ese
  usuario pierde un permiso, la api key también lo pierde.

## Pasos en el portal

1. Entra al portal donde administras tu negocio (en Tu Catálogo,
   [portal.tucatalogo.co](https://portal.tucatalogo.co)).
2. Ve a **Configuración → API Keys**.
3. Toca **Nueva api key**, ponle un nombre (ej. "IA en mi computador") y
   elige cuándo vence: 30, 90, 180 o 365 días, o sin vencimiento.
4. Toca **Descargar**. Se baja un archivo `api-key-<negocio>-<prefijo>.csv`
   con el id de tu negocio, la api key, la URL de la API y el nombre del
   negocio.

La api key solo se muestra una vez. Si cierras la ventana sin descargarla,
revócala y crea otra.

## Dónde ponerla

Copia el CSV, sin editarlo ni cambiarle el nombre, a la carpeta
`credentials/` donde trabajas. Eso es todo: el CSV ya dice a qué API
conectarse, así que sirve igual para tucatalogo.co que para otra
plataforma construida sobre Tu Catálogo.

**Varios negocios**: pon un CSV por negocio en la misma carpeta y dile a
la IA en cuál trabajar ("muéstrame las líneas de Titín"). Para ver cuáles
tienes:

```bash
<carpeta-de-la-skill>/scripts/tc-api.sh negocios
```

**Sin CSV** (opcional): define en el entorno o en un `.env`
`TUCATALOGO_TENANT_ID` y `TUCATALOGO_API_KEY`, y `TUCATALOGO_API_URL` si
tu negocio no está en tucatalogo.co.

**CSV descargado antes** (solo `tenantId,apiKey`): sigue sirviendo. Si tu
negocio no está en tucatalogo.co, define `TUCATALOGO_API_URL`, o crea una
api key nueva para bajar el CSV completo.

## Cuidados

- Nunca subas el CSV ni el `.env` a GitHub ni los pegues en un chat. Deja
  `credentials/` y `.env` en tu `.gitignore`.
- Si crees que alguien la vio, revócala en **Configuración → API Keys** y
  crea otra.

## Probar que funciona

```bash
<carpeta-de-la-skill>/scripts/tc-api.sh GET /api/api-keys/me
```

Debe terminar en `[HTTP 200]`. Errores comunes:

- **Faltan credenciales**: no hay ningún CSV en `credentials/`.
- **Hay varios negocios configurados**: di en cuál trabajar
  (`TUCATALOGO_NEGOCIO=<nombre>`).
- **401 / 403**: la api key venció, se revocó o es de otro negocio.
