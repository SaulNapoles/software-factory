<img src="assets/logo.svg" alt="" width="72" align="right">

# Cambios

Lo que cambia en cada versión para quien usa la fábrica. La más reciente va primero.

## 0.5.1 (30 de diciembre de 2026)

Primera versión pública.

- **Los hooks ya no vigilan solo `Bash`:** también revisan los comandos ejecutados con [herramientas MCP compatibles](SECURITY.md#qué-no-cubren-los-hooks).
- **Más secretos detectados:** claves de OpenAI, SendGrid y Telegram, claves `service_role` de Supabase, webhooks y URL de bases de datos con contraseña.
- **Más archivos de credenciales bloqueados:** `.dev.vars`, `*.p8` y `service-account*.json`.
- **Más borrados bloqueados:** la carpeta actual escrita como `$PWD`, `.git`, las carpetas superiores, las principales de tu usuario y `find … -delete` sin filtro.
- **Scripts remotos:** se bloquea un `curl` conectado a cualquier intérprete, como `python3`, y no solo a `bash`.
- **Corregido:** `git push` y `git commit` pasaban sin revisión si llevaban opciones globales, como `git -c … push`.
- **Plantilla de seguridad:** sus acciones e imágenes quedan fijadas a una versión exacta.
- **Open source con licencia MIT.** El paquete de cada versión se publica con una atestación que [puedes comprobar](SECURITY.md#comprobar-una-versión).

## 0.5.0 (23 de diciembre de 2026)

Menos agentes y menos consumo, a partir del primer uso real. Detalles y mediciones en la [revisión 0.5.0](docs/revision-0.5.0.md).

- **Un agente por defecto en todos los flujos.** El trabajo se hace en tu sesión; `--team` propone un equipo y pide permiso.
- **Límite de agentes:** un hook pide confirmación desde el segundo agente de una misma solicitud, o desde el cuarto en modo `calidad`.
- **Menos carga fija:** de unos 4,200 a unos 900 tokens por sesión.
- **Sonnet por defecto.** Opus se usa solo en modo `calidad`.
- **`audit-project`** revisa solo las áreas que el proyecto necesita y entrega un documento de 150 líneas como máximo.
- **`ship-feature`** ya no lanza una auditoría cuando falta `.factory/`.
- **`init`** ya no recomienda las plantillas de seguridad en proyectos sin servidor, cuentas ni publicación.

## 0.4.0 (23 de diciembre de 2026)

Correcciones de seguridad y primeras pruebas automáticas. La lista completa está en la [revisión 0.4.0](docs/revision-0.4.0.md).

- **Corregido: `git add -A && git commit` podía incluir una clave.** Ahora se revisa también lo que el propio comando va a agregar, aunque no tengas `gitleaks`.
- **Corregido: algunos borrados de la carpeta personal o de la raíz no se bloqueaban**, como `rm -rf "$HOME"`.
- **Corregido: se podía reescribir o publicar `main` sin aviso** con `git push origin +main` o `HEAD:main`.
- **Corregido: sin `jq` se omitían las confirmaciones.** Ahora basta con `python3`, y se avisa si faltan los dos.
- **Nuevas confirmaciones** para Supabase, `wrangler pages deploy`, `gh pr merge` y `gh repo delete`.
- **Menos bloqueos por error**, como `curl … | shasum` o un mensaje de commit que menciona "drop database".
- **Los agentes ya pueden leer las skills que mencionan** y usar los MCP recomendados.
- **La plantilla de CI** ya no falla en repos privados sin GitHub Code Security ni en sitios sin dependencias.

## 0.3.0 (23 de diciembre de 2026)

La versión más antigua que conserva el historial.

- **31 agentes y 50 skills** para web, backend, móvil, escritorio, relojes, TV, juegos, IA, datos e IoT.
- **Flujos** para llevar una idea hasta su publicación, trabajar sobre código existente, corregir errores urgentes y cotizar a clientes.
- **Tres aprobaciones humanas:** alcance (G1), arquitectura (G2) y publicación (G3).
- **Seguridad en todas las fases** y hooks que revisan comandos, commits y secretos.
- **Estado en `.factory/`** para retomar el trabajo otro día.
