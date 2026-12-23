# Software Factory

Plugin privado de Claude Code: 31 agentes y 50 skills que llevan una idea, el brief de un cliente o un código existente hasta una versión lista para publicar, con seguridad en cada fase y tres aprobaciones humanas.

**Versión:** 0.4.0 · **Marketplace:** `factory-hub` · **Licencia:** privada

- ¿No programas? Empieza por la [guía para personas que no programan](docs/guia-no-programadores.md).
- Qué se revisó y qué falta: [revisión 0.4.0](docs/revision-0.4.0.md).

## Instalación

Necesitas Claude Code 2.1.271 o posterior, `git`, `bash` y `jq` o `python3` (los hooks no protegen sin uno de los dos).

```bash
gh auth login && gh auth setup-git      # una sola vez, para leer este repo privado
claude plugin marketplace add SaulNapoles/software-factory
cd mi-proyecto
claude plugin install software-factory@factory-hub --scope project
```

Instálalo **por proyecto**: el plugin agrega unos 5,000 tokens a cada sesión donde está activo (medido con `claude plugin details software-factory`).

Después ejecuta `/plugin configure software-factory@factory-hub`:

| Opción | Valores | Por defecto |
|---|---|---|
| `experience_level` | `no-tecnico`, `intermedio`, `experto` | `no-tecnico` |
| `cost_mode` | `ahorro`, `equilibrado`, `calidad` | `equilibrado` |

## Uso

```bash
claude --agent software-factory:orchestrator   # el orquestador dirige la sesión
```

O en una sesión normal, con `/software-factory:<comando>`:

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

## Cómo funciona

El orquestador clasifica el proyecto (XS, S, M o L) y usa solo los agentes que ese tamaño necesita. Los agentes se pasan el trabajo por archivos en `.factory/`, dentro de cada proyecto; `STATE.md` permite retomar otro día.

| Aprobación | Qué apruebas |
|---|---|
| **G1** | Alcance y perfil de seguridad |
| **G2** | Stack, arquitectura y amenazas |
| **G3** | Cualquier publicación, despliegue o gasto |

## Protecciones automáticas

| Hook | Qué hace |
|---|---|
| `guard-bash` | Bloquea borrados masivos, force-push a main y scripts remotos. Pide confirmación para publicar, desplegar, tocar bases remotas, hacer push a main o escanear objetivos no locales. |
| `guard-commit` | Revisa lo que entra al commit y lo bloquea si hay secretos o archivos `.env`. Usa `gitleaks` además, si está instalado. |
| `guard-secrets` | Impide escribir llaves o archivos `.env` reales. |
| `autoformat` | Formatea con la herramienta del proyecto. |
| `session-start`, `log-subagent` | Recuperan el estado y registran la actividad. |

Son una red de seguridad, no un sandbox: un comando rebuscado puede evadirlas. Revisa lo que apruebas.

## Desarrollo del plugin

```bash
bash tests/hooks.sh && python3 tests/structure.py
claude plugin validate ./plugins/software-factory && claude plugin validate .
```

Para publicar cambios, sube `version` en `plugins/software-factory/.claude-plugin/plugin.json` y en este README. Sin eso, las instalaciones no se actualizan. Para recibirlos:

```bash
claude plugin marketplace update factory-hub
claude plugin update software-factory@factory-hub --scope project
```

```
.claude-plugin/marketplace.json     catálogo
plugins/software-factory/           agents/ skills/ hooks/ scripts/ templates/
docs/                               guías, mercado, revisión
tests/                              pruebas de hooks y de estructura
```

## Límites

- iOS, watchOS y tvOS se compilan en macOS con Xcode; relojes, TV e IoT se prueban en equipos reales. Lo que no se pudo ejecutar se marca **UNVERIFIED LOCALLY**.
- Las reglas de tiendas y la normativa cambian: se verifican en la fuente oficial antes de publicar.
- Contratos, impuestos y protección de datos requieren abogado y contador.
