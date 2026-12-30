# Skills de Tu Catálogo

Skills para que una IA (Claude Code, Codex, Cursor u otra) trabaje con
[Tu Catálogo](https://tucatalogo.co): armar el catálogo de un negocio y
mantener sus datos al día con la API.

| Skill | Para qué |
|---|---|
| [`armar-catalogo`](skills/armar-catalogo/SKILL.md) | Arma el catálogo de un negocio como JSON para ver en [tucatalogo.co/arma-tu-catalogo](https://tucatalogo.co/arma-tu-catalogo). No necesita cuenta. |
| [`tucatalogo-api`](skills/tucatalogo-api/SKILL.md) | Lee y actualiza productos, líneas, colecciones, blogs, pedidos y la página del catálogo de tu negocio con tu api key. |
| [`tucatalogo-ayuda`](skills/tucatalogo-ayuda/SKILL.md) | Te explica cómo configurar cualquier cosa del portal (variantes, entregas, métodos de pago, inventarios...) leyendo la wiki oficial. No necesita cuenta. |

## Instalar

```bash
npx skills add tucatalogo/skills
```

Cada skill es una carpeta con un `SKILL.md`, en el formato estándar de
skills para agentes.

¿Usas ChatGPT u otra IA de chat? Copia el contenido de
[`skills/armar-catalogo/SKILL.md`](skills/armar-catalogo/SKILL.md),
pégalo en el chat y cuéntale de tu negocio. `tucatalogo-api` necesita una
IA que pueda correr comandos en tu computador.

## API key

Para `tucatalogo-api` necesitas la api key de tu negocio. Cómo sacarla y
dónde guardarla: [credenciales](skills/tucatalogo-api/references/credenciales.md).

Descarga el CSV del portal y cópialo, sin editarlo, a `credentials/` en
la carpeta donde trabajas. El CSV ya trae la URL de la API de tu
plataforma, sea tucatalogo.co u otra construida sobre Tu Catálogo. Si
manejas varios negocios, pon un CSV por cada uno y dile a la IA en cuál
trabajar.

## Un workspace listo

[tucatalogo/harness](https://github.com/tucatalogo/harness) trae una
carpeta lista para abrir con tu IA, con estas skills y las credenciales
configuradas.

## Licencia

[MIT](LICENSE).
