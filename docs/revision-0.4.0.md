# Revisión 0.4.0

Revisión hecha con Claude Opus 5.6 el 23 de diciembre de 2026 sobre la versión 0.3.0. Alcance: hooks ejecutados con casos de prueba; orquestador, líder técnico, skills principales y plantillas leídos; configuración comparada con la documentación oficial de Claude Code. **No** se ejecutó un proyecto completo de punta a punta.

## Corregido

| Problema en 0.3.0 | Consecuencia | Cambio |
|---|---|---|
| El escaneo previo al commit solo veía lo que ya estaba en staging | `git add -A && git commit` pasaba con una llave dentro | Revisa también lo que el propio comando va a agregar |
| Sin `gitleaks`, ese escaneo no hacía nada | Sin protección y sin aviso | Patrones propios siempre activos |
| `rm -rf ~/`, `rm -rf "$HOME"` y `rm -r -f /` no se bloqueaban | Posible pérdida de datos | Análisis por comando y por destino |
| `git push origin +main` y `HEAD:main` pasaban sin aviso | Reescribir o publicar main sin aprobación | Bloqueo o confirmación; también detecta `git push` estando en main |
| Sin `jq`, las confirmaciones se omitían en silencio | Publicaciones sin preguntar | Ya no dependen de `jq`; avisa si faltan `jq` y `python3` |
| No había confirmación para Supabase, `wrangler pages deploy`, `gh pr merge` ni `gh repo delete` | Cambios remotos sin aprobación | Agregadas |
| Falsos bloqueos: `curl … \| shasum` y mensajes de commit que mencionan "drop database" | Trabajo interrumpido | Corregidos |
| Los agentes nombraban skills que no podían abrir con sus herramientas | Trabajaban sin esas reglas | Cada agente recibe la ruta para leerlas |
| Los MCP recomendados (Context7, Playwright) no estaban permitidos en los agentes | Instalarlos no servía a los especialistas | Permitidos en los roles que los usan |
| Los proyectos S siempre lanzaban `security-architect` en Opus | Gasto innecesario, contrario a la tabla de tamaños | El orquestador escribe el perfil Básico |
| La plantilla de CI fallaba en repos privados sin GitHub Code Security y en sitios sin dependencias | CI en rojo sin un problema real | Tolera ambos casos |
| El plugin no tenía pruebas ni CI | Regresiones invisibles | `tests/` y workflow |
| README de unas 5,900 palabras | Difícil de mantener | Reescrito como referencia corta |

## Recomendaciones pendientes, en orden

1. **Probarla en una funcionalidad real.** Usa `ship-feature` en un proyecto real y anota tokens, tiempo y retrabajo. Es la prueba que falta y decide todo lo demás.
2. **Medir contra Claude Code sin el plugin.** `claude plugin eval` compara ambos. Empieza con 3 casos: `quick`, `ship-feature` y `review`. Si un flujo no mejora el resultado, elimínalo.
3. **Separar en varios plugins.** El plugin suma unos 5,000 tokens por sesión. Propuesta: núcleo (web, backend, base de datos, QA, revisión), móvil, plataformas especiales (TV, relojes, juegos, IoT, escritorio), seguridad avanzada y negocio.
4. **Reducir roles que se traslapan.** Candidatos: `privacy-engineer` y `secops-engineer` como skills de `security-architect`; `proposal-writer` con `market-analyst`. Decidir con los datos del punto 1.
5. **Límites de gasto reales.** Hoy "máximo 3 intentos" es solo una instrucción. Los agentes aceptan `maxTurns` y `effort`; conviene fijarlos después de medir.
6. **Kits con código.** `starter-kits` es una tabla, no plantillas. El ahorro llegará al convertir en plantilla lo ya construido en otros proyectos (autenticación, Supabase, Cloudflare).
7. **Fijar las acciones de la plantilla de seguridad** a un SHA y las imágenes a un digest antes de usarla en un proyecto.
