# Software Factory (repositorio del plugin)

Este repo es un marketplace de Claude Code (`factory-hub`) con un solo plugin en `plugins/software-factory/`.

- Antes de cada commit: `bash tests/hooks.sh && python3 tests/structure.py && claude plugin validate ./plugins/software-factory`.
- Todo cambio en `scripts/guard-*.sh` lleva su caso en `tests/hooks.sh`, tanto el que debe bloquear como el que debe pasar. Debe funcionar con bash 3.2 y las herramientas BSD de macOS.
- Los agentes de plugin ignoran `hooks`, `mcpServers`, `permissionMode` e `initialPrompt` en su frontmatter.
- Al publicar, sube `version` en `plugin.json` y en `README.md`, y agrega su entrada al inicio de `CHANGELOG.md`; `tests/structure.py` lo comprueba.
- Prompts de agentes en inglés; documentación para el usuario en español.
- Ningún flujo lanza agentes sin permiso y ninguna skill carga su descripción en cada sesión; `tests/structure.py` lo comprueba.
- Pendientes priorizados: `docs/revision-0.5.0.md`.
