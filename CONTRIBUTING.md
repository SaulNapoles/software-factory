<img src="assets/logo.svg" alt="" width="72" align="right">

# Cómo contribuir

Gracias por probar la fábrica. Buscamos que mejore aquí, con lo que cada persona descubre al usarla. Puedes escribir en español o en inglés, y no hace falta programar para ayudar.

## Pruébala y cuéntanos

Instálala con los pasos del [README](README.md#instalación), úsala en un proyecto y [abre un issue](https://github.com/SaulNapoles/software-factory/issues). También sirve saber qué funcionó bien. Incluye:

- Qué querías lograr y qué comando usaste.
- Qué esperabas y qué pasó.
- Tu nivel (`experience_level`), modo de costo (`cost_mode`), versión de la fábrica, `claude --version` y sistema operativo.
- Si puedes, lo que gastó (`/usage`) y lo que tuviste que corregir a mano.

Quita antes las claves, los datos de clientes y cualquier otra información privada. Si encontraste una forma de evadir los hooks u otro problema de seguridad, no abras un issue: sigue [SECURITY.md](SECURITY.md).

## Dónde hace falta ayuda

- **Usarla en proyectos reales**, sobre todo `ship-feature`, y comparar el resultado con Claude Code sin el plugin.
- **Hooks:** comandos peligrosos comunes que no piden confirmación, o comandos normales que se bloquean por error.
- **Roles y skills que sobran:** si algo no mejora el resultado, preferimos quitarlo.
- **La guía para personas que no programan:** dinos en qué paso te atoraste.

Los pendientes están en la [revisión 0.5.0](docs/revision-0.5.0.md#pendientes-en-orden).

## Proponer un cambio

Si es grande (un rol, una skill o un flujo nuevo), abre primero un issue para acordarlo. Después:

1. Haz un fork, crea una rama y realiza el cambio.
2. Pruébalo en un proyecto de ejemplo, sin instalarlo:
   ```bash
   claude --plugin-dir /ruta/a/software-factory/plugins/software-factory
   ```
3. Ejecuta las pruebas. Necesitas `git`, `bash`, `python3` y Claude Code:
   ```bash
   bash tests/hooks.sh && python3 tests/structure.py
   claude plugin validate ./plugins/software-factory && claude plugin validate .
   ```
4. Abre un pull request hacia `main` con un solo cambio. Explica qué problema resuelve y cómo lo probaste.

GitHub repite las pruebas en Linux y macOS, y además ejecuta `shellcheck`, `gitleaks` y `actionlint`.

## Reglas del proyecto

| Si cambias… | Ten en cuenta |
|---|---|
| `scripts/guard-*.sh` | Agrega a `tests/hooks.sh` un caso que deba detectarse y otro que deba pasar. Debe funcionar con bash 3.2 y las herramientas de macOS. |
| `agents/` | Instrucciones en inglés, descripción de 150 caracteres como máximo y sin Opus por defecto. |
| `skills/` | Conserva `disable-model-invocation: true`, para que su descripción no se cargue en cada sesión. |
| Cualquier flujo | Un agente por defecto. Ninguno lanza más sin pedir permiso. |
| Documentación | En español y con palabras sencillas. |

No cambies `version`: se sube al publicar.

Al contribuir, aceptas que tu aporte se publique con la [licencia MIT](LICENSE) del proyecto.
