<h1>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/logo-dark.svg">
    <img src="assets/logo-light.svg" alt="Software Factory" height="64">
  </picture>
</h1>

**De una idea a una versión lista para publicar, con Claude Code.** Este plugin reúne 31 roles y 50 skills, con seguridad en cada fase y tres aprobaciones humanas. También sirve si partes del brief de un cliente o de un código existente.

[![ci](https://github.com/SaulNapoles/software-factory/actions/workflows/ci.yml/badge.svg)](https://github.com/SaulNapoles/software-factory/actions/workflows/ci.yml)
[![Última versión](https://img.shields.io/github/v/release/SaulNapoles/software-factory?label=versi%C3%B3n&color=ffb454)](https://github.com/SaulNapoles/software-factory/releases/latest)
[![Licencia: MIT](https://img.shields.io/badge/licencia-MIT-blue.svg)](LICENSE)

<img src="assets/flujo.png" width="960" alt="Las cuatro fases: descubrir, diseñar, construir y publicar. Entre una y otra apruebas tú: G1, alcance y seguridad; G2, stack y arquitectura; G3, publicar o gastar.">

**Versión:** 0.5.1 · **Marketplace:** `factory-hub`

[Guía si no programas](docs/guia-no-programadores.md) · [Cambios](CHANGELOG.md) · [Pendientes](docs/revision-0.5.0.md#pendientes-en-orden) · [Seguridad](SECURITY.md) · [Cómo contribuir](CONTRIBUTING.md)

## Por qué

| | Qué hace | Qué ganas |
|---|---|---|
| **Un agente por defecto** | Claude trabaja en tu sesión y usa los roles como áreas por cubrir, no como agentes que lanzar. | Gastas menos. Un equipo solo se lanza si lo pides o lo autorizas. |
| **Tres aprobaciones** | Se detiene antes de diseñar, de construir y de publicar. | Tú decides el alcance, la arquitectura y el gasto. |
| **Protecciones automáticas** | Unos hooks revisan comandos, commits y archivos antes de que se ejecuten o se guarden. | Una red de seguridad contra borrados masivos y secretos filtrados. |
| **Estado en archivos** | Guarda el avance en `.factory/`, dentro de tu proyecto. | Puedes cerrar la sesión y retomar otro día. |

## Instalación

Necesitas Claude Code 2.1.271 o posterior, `git`, `bash` y `jq` o `python3` (los hooks no protegen sin uno de los dos).

```bash
claude plugin marketplace add SaulNapoles/software-factory
cd mi-proyecto
claude plugin install software-factory@factory-hub --scope project
```

Instálalo **por proyecto**, para que no agregue nada a los que no lo usan.

### Configuración

Abre Claude Code en tu proyecto y ejecuta `/plugin configure software-factory@factory-hub`:

| Opción | Valores | Por defecto |
|---|---|---|
| `experience_level` | `no-tecnico`, `intermedio`, `experto` | `no-tecnico` |
| `cost_mode` | `ahorro`, `equilibrado`, `calidad` | `equilibrado` |

### Actualizar

```bash
claude plugin marketplace update factory-hub
claude plugin update software-factory@factory-hub --scope project
```

## Uso

En una sesión de Claude Code, escribe `/software-factory:<comando>`. Si no sabes cuál usar, empieza con:

```
/software-factory:start
```

| Situación | Comando |
|---|---|
| No sé por dónde empezar | `start` |
| Cambio pequeño | `quick "…"` |
| Funcionalidad nueva en un proyecto existente | `ship-feature "…"` |
| Producto nuevo completo | `new-project "…"` |
| Por fases | `discover` → `architect` → `build` → `release` |
| Entrar a un código existente | `init`, luego `audit-project` |
| Revisar un diff o PR | `review` |
| Error en producción | `hotfix "…"` |
| Seguridad | `security-audit`, `threat-model` |
| Cotizar a un cliente | `estimate-proposal "…"`, `market-research "…"` |
| Estado, requisitos, aprendizaje | `status`, `setup-check`, `retro` |

También puedes dejar que el orquestador dirija toda la sesión:

```bash
claude --agent software-factory:orchestrator
```

## Cómo funciona

**Un agente por defecto.** Claude hace el trabajo en tu sesión y usa los 31 roles como áreas por cubrir, no como agentes que lanzar. Clasifica el proyecto (XS, S, M o L) y cubre solo lo que ese tamaño necesita. Para usar un equipo, agrega `--team` al comando: te dirá qué agentes propone y por qué.

Cada solicitud puede lanzar **1 agente** de la fábrica (3 en modo `calidad`); del siguiente en adelante, un hook te pide permiso. Para cambiar el límite, define `SOFTWARE_FACTORY_MAX_AGENTS` en tu entorno. El trabajo queda en archivos en `.factory/`, dentro de cada proyecto; `STATE.md` permite retomar otro día.

| Aprobación | Qué apruebas |
|---|---|
| **G1** | Alcance y perfil de seguridad |
| **G2** | Stack, arquitectura y amenazas |
| **G3** | Cualquier publicación, despliegue o gasto |

## Gastar menos

- `/clear` al cambiar de tarea o al terminar una fase: el estado queda en `.factory/`.
- `/model sonnet` para el trabajo normal.
- `/mcp`: desactiva en el proyecto los servidores que no uses.
- `quick` o un prompt acotado para cambios pequeños.

## Protecciones automáticas

| Hook | Qué hace |
|---|---|
| `guard-bash` | Bloquea borrados masivos (raíz, home y sus carpetas principales, `.git`, carpeta actual o superior), force-push a main y scripts remotos. Pide confirmación para publicar, desplegar, tocar bases remotas, hacer push a main o escanear objetivos no locales. |
| `guard-commit` | Revisa lo que entra al commit y lo bloquea si hay secretos o archivos con credenciales (`.env`, `.dev.vars`, `*.p8`, `service-account*.json`). Usa `gitleaks` además, si está instalado. |
| `guard-agents` | Pide permiso cuando una solicitud lanza más agentes que el límite. |
| `guard-secrets` | Impide escribir llaves o archivos de credenciales reales. |
| `autoformat` | Formatea con la herramienta del proyecto. |
| `session-start`, `log-subagent` | Recuperan el estado y registran la actividad. |

`guard-bash` y `guard-commit` vigilan `Bash` y algunas herramientas MCP que ejecutan comandos; [SECURITY.md](SECURITY.md#qué-no-cubren-los-hooks) dice cuáles. Las demás no pasan por ellos.

Son una red de seguridad, no un sandbox: un comando rebuscado puede evadirlas. Revisa lo que apruebas. Los límites conocidos, cómo reportar un fallo y cómo comprobar una versión están en [SECURITY.md](SECURITY.md).

## Límites

- iOS, watchOS y tvOS se compilan en macOS con Xcode; relojes, TV e IoT se prueban en equipos reales. Lo que no se pudo ejecutar se marca **UNVERIFIED LOCALLY**.
- Las reglas de tiendas y la normativa cambian: se verifican en la fuente oficial antes de publicar.
- Contratos, impuestos y protección de datos requieren abogado y contador.

## Contribuir

Los issues y pull requests son bienvenidos, también si no programas: [cómo contribuir](CONTRIBUTING.md).

### Desarrollo del plugin

```bash
bash tests/hooks.sh && python3 tests/structure.py
claude plugin validate ./plugins/software-factory && claude plugin validate .
```

Para publicar cambios, sube `version` en `plugins/software-factory/.claude-plugin/plugin.json` y en este README, y explica los cambios en `CHANGELOG.md`. Si no subes la versión, las instalaciones no se actualizan. Al subir la etiqueta `vX.Y.Z`, el workflow `release` repite las pruebas, firma el paquete con una atestación y lo publica.

```
.claude-plugin/marketplace.json     catálogo
plugins/software-factory/           agents/ skills/ hooks/ scripts/ templates/
assets/                             logo e imágenes
docs/                               guías, mercado, revisión
tests/                              pruebas de hooks y de estructura
```

## Licencia

[MIT](LICENSE)
