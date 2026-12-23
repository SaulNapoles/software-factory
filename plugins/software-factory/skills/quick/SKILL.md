---
name: quick
description: Cambio pequeño y barato - un texto, un estilo, un bug acotado o una función simple - sin lanzar agentes.
argument-hint: "<qué quieres cambiar, en tus palabras>"
disable-model-invocation: true
---

Cambio rápido: `$ARGUMENTS`

1. Lee `.factory/STATE.md` y el `CLAUDE.md` del proyecto si existen. Si el cambio resulta ser más grande que XS (varias pantallas, datos nuevos, pagos, login, otra plataforma), **detente** y explica en lenguaje sencillo por qué conviene usar `/software-factory:ship-feature`, con su costo aproximado relativo.
2. Haz el cambio tú, en esta sesión y **sin lanzar agentes**. Lee solo los archivos que toca.
3. Exige evidencia: build y pruebas existentes en verde; si no hay pruebas, una comprobación concreta (comando o captura).
4. Si tocó login, datos personales, pagos, permisos o dependencias nuevas → ofrece un `code-reviewer`. Si no, salta la revisión y dilo.
5. Resume para el usuario en 3 líneas: qué cambió, cómo se comprobó, cómo verlo. Ofrece hacer commit; no publiques ni hagas push sin aprobación.
