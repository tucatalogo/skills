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
4. Toca **Descargar**. Se baja un archivo `api-key-<prefijo>.csv` con dos
   columnas: `tenantId,apiKey`.

La api key solo se muestra una vez. Si cierras la ventana sin descargarla,
revócala y crea otra.

## Dónde ponerla

Elige una de las dos formas:

- **Archivo**: copia el CSV, sin editarlo, a `credentials/api-key.csv` en
  la carpeta donde trabajas.
- **Variables de entorno** (o un archivo `.env`):

  ```bash
  TUCATALOGO_TENANT_ID=<tenantId del CSV>
  TUCATALOGO_API_KEY=<apiKey del CSV>
  ```

Si tu negocio no está en tucatalogo.co sino en otra plataforma construida
sobre Tu Catálogo, agrega también la URL de su API:

```bash
TUCATALOGO_API_URL=https://api.<dominio-de-tu-plataforma>
```

Sin esa variable se usa `https://api.tucatalogo.co`.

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

- **Faltan credenciales**: el CSV no está en `credentials/api-key.csv` o
  faltan las variables.
- **401 / 403**: la api key venció, se revocó o es de otro negocio.
