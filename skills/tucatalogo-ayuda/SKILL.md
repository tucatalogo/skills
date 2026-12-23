---
name: tucatalogo-ayuda
description: Explica cómo se configura y se usa Tu Catálogo (tucatalogo.co) consultando su wiki oficial — productos con variantes, tipos de producto, categorías, entregas, métodos de pago, inventarios, bodegas, roles, pedidos y demás. Úsala cuando pregunten "cómo hago…", "qué es…", "dónde se configura…" o "por qué no me aparece…" sobre el portal de Tu Catálogo o de una plataforma construida sobre él.
---

# Ayuda de Tu Catálogo

La fuente de verdad de cómo funciona el portal es su wiki. No respondas de
memoria ni supongas pantallas o botones: consulta el tema en la wiki y
responde con lo que dice, usando las mismas palabras del portal.

## Pasos

1. **Busca el tema** en el índice de la wiki:

   ```bash
   <carpeta-de-esta-skill>/scripts/wiki.sh
   ```

   Imprime una línea por tema: `slug | título | categoría | resumen | modos`.
   Elige el o los temas que respondan la pregunta. Muchas preguntas cruzan
   dos temas (ej. "productos con varias variantes" = `variantes` +
   `tipos-de-producto`).

2. **Lee el tema completo**:

   ```bash
   <carpeta-de-esta-skill>/scripts/wiki.sh variantes
   ```

   Los temas enlazan a otros como `/wiki/<slug>`: si la respuesta depende
   de uno de ellos, léelo también.

3. **Responde** en pasos cortos, con los nombres de menús y botones tal
   como salen en la wiki. Al final deja el enlace del tema para que el
   usuario lo abra: `<portal>/wiki/<slug>` (ej.
   `https://portal.tucatalogo.co/wiki/variantes`).

4. **Si el usuario quiere que lo hagas tú** y la skill `tucatalogo-api`
   está instalada, ofrece hacerlo por la API después de explicar. Si la
   API no cubre ese cambio, dile en qué pantalla del portal lo hace.

## Lo que hay que saber de la wiki

- **Modos**: cada tema dice en qué modos aplica. `multi-tenant` es
  tucatalogo.co; los `ecommerce*` son plataformas propias construidas sobre
  Tu Catálogo. Si un tema no aplica a la plataforma del usuario, dilo en
  vez de explicarlo.
- **Bloques `:::role`**: partes que solo ve un rol o un plan. Si la
  respuesta está en uno, aclara que depende del plan o del rol del usuario.
- **Si la wiki no lo cubre**, dilo así ("la wiki no habla de esto") y
  sugiere escribirle a soporte por WhatsApp desde el portal. No inventes
  la respuesta.

## Otra plataforma

Por defecto la wiki se lee de `https://portal.tucatalogo.co`. Si el negocio
está en otra plataforma construida sobre Tu Catálogo, define
`TUCATALOGO_PORTAL_URL` (en el entorno o en `.env`), ej.
`TUCATALOGO_PORTAL_URL=https://portal.parsek.com.co`. Si no está definida y
`TUCATALOGO_API_URL` sí, se usa la misma dirección con `portal.` en vez de
`api.`. Con la skill `tucatalogo-api`, `tc-api.sh negocios` muestra la URL
de la API de cada negocio: cambia `api.` por `portal.` y pásala inline
(`TUCATALOGO_PORTAL_URL=https://portal.parsek.com.co wiki.sh variantes`).
