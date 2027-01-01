<img src="../assets/logo.svg" alt="" width="72" align="right">

# MCPs recomendados (opcionales)

El plugin **no activa servidores MCP automáticamente**: instalar código de terceros es decisión tuya. Estos amplían a los agentes. Verifica el nombre de paquete y permisos antes de instalar y usa el alcance mínimo.

| Necesidad | Servidor sugerido | Instalación (ejemplo) | Lo usan |
|---|---|---|---|
| Documentación actualizada de librerías | Context7 | `claude mcp add context7 -- npx -y @upstash/context7-mcp` | todos los ingenieros, architect |
| Pruebas E2E web / navegador | Playwright MCP | `claude mcp add playwright -- npx -y @playwright/mcp@latest` | qa-engineer, web-engineer |
| Repos, PRs, issues | GitHub MCP (o `gh` CLI, ya soportado por Bash) | según instrucciones oficiales de GitHub | tech-lead, release-manager |
| Diseño compartible | Figma / Canva | conector desde claude.ai o `claude mcp add` | ux-designer |
| Errores en producción | Sentry | conector oficial con OAuth | debugger, release-manager |
| Bases de datos de desarrollo | servidor MCP de Postgres/Supabase en **solo lectura** y contra entornos de desarrollo | oficial del proveedor | database-engineer |

Para activarlos solo en proyectos concretos, usa `--scope project` y revisa `.mcp.json` en el repo del proyecto. Nunca conectes MCPs con permisos de escritura a producción sin Gate G3.
