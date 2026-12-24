---
name: tucatalogo-ayuda
description: Explica cómo se configura y se usa Tu Catálogo (tucatalogo.co) consultando su wiki oficial — productos con variantes, tipos de producto, categorías, entregas, métodos de pago, inventarios, bodegas, roles, pedidos y demás. Úsala cuando pregunten "cómo hago…", "qué es…", "dónde se configura…" o "por qué no me aparece…" sobre el portal de Tu Catálogo o de una plataforma construida sobre él.
---

# Ayuda de Tu Catálogo

La fuente de verdad de cómo funciona el portal es la wiki de tucatalogo.co.
No respondas de memoria ni supongas pantallas o botones: consulta el tema y
responde con lo que dice, usando las mismas palabras del portal.

## Dos wikis, los mismos temas

- **Tu Catálogo** (`https://tucatalogo.co/wiki`): negocios en
  tucatalogo.co, con planes Free, Starter, Pro y Premium.
- **Ecommerce a la medida** (`https://tucatalogo.co/wiki/ecommerce-a-la-medida`):
  plataformas propias construidas sobre Tu Catálogo (Parsek, Titín,
  Estámpalo…). Tiene temas que Tu Catálogo no tiene (caja, bodegas,
  inventarios, proveedores, gastos).

Los artículos son los mismos; cada índice dice cuáles tiene y desde qué
plan. Para saber cuál aplica: si la skill `tucatalogo-api` está instalada,
`tc-api.sh negocios` muestra la URL de la API de cada negocio —
`https://api.tucatalogo.co` es Tu Catálogo, cualquier otra es ecommerce a la
medida—. Si no hay credenciales, asume Tu Catálogo salvo que el usuario diga
otra cosa.

## Pasos

1. **Busca el tema** en el índice:

   ```bash
   <carpeta-de-esta-skill>/scripts/wiki.sh
   ```

   Imprime una línea por tema:
   `slug | título | categoría | Tu Catálogo | Ecommerce a la medida | resumen`.
   En las columnas de cada wiki sale `todos` (todos los planes),
   `desde <plan>` o `-` (no está en esa wiki). Muchas preguntas cruzan dos
   temas (ej. "productos con varias variantes" = `variantes` +
   `tipos-de-producto`).

2. **Lee el tema completo**:

   ```bash
   <carpeta-de-esta-skill>/scripts/wiki.sh variantes
   ```

   Los temas enlazan a otros como `/wiki/<slug>`: si la respuesta depende
   de uno de ellos, léelo también.

3. **Responde** en pasos cortos, con los nombres de menús y botones tal
   como salen en la wiki.
   - Si el tema dice `desde <plan>` en la wiki del usuario, menciónalo una
     vez, sin insistir (ej. "esto viene desde el plan Pro").
   - Si dice `-`, el tema no aplica a su plataforma: dilo en vez de
     explicarlo.
   - Al final deja el enlace en su wiki:
     `https://tucatalogo.co/wiki/<slug>` o
     `https://tucatalogo.co/wiki/ecommerce-a-la-medida/<slug>`.

4. **Si el usuario quiere que lo hagas tú** y la skill `tucatalogo-api`
   está instalada, ofrece hacerlo por la API después de explicar. Si la
   API no cubre ese cambio, dile en qué pantalla del portal lo hace.

**Si la wiki no lo cubre**, dilo así ("la wiki no habla de esto") y sugiere
escribirle a soporte por WhatsApp desde el portal. No inventes la
respuesta.
