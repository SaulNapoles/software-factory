# Software Factory (plugin de Claude Code)

Fábrica de software multi-agente para ofrecer servicios de desarrollo y construir proyectos personales. Un **orquestador** coordina 30 agentes especialistas (producto, UX, arquitectura, ingeniería por plataforma, QA, release y un **gremio de seguridad DevSecOps** que actúa en todas las fases) a través de un pipeline con **compuertas humanas**, estado persistente en `.factory/`, skills con las mejores prácticas por stack y hooks de seguridad. Cubre web, backend, iOS, Android, cross-mobile, desktop, wearables, TV, juegos, IA, datos e IoT.

Este repositorio es a la vez un **marketplace** (`factory-hub`) y contiene el plugin `software-factory`.

## Arquitectura

```mermaid
flowchart TD
  U[Tú / cliente] --> O[orchestrator]
  O --> SP[security-architect: perfil de seguridad]
  SP --> D1[market-analyst] & D2[product-manager] & D3[ux-designer] & D4[proposal-writer] & PV[privacy-engineer]
  D1 & D2 & D3 --> G1{{G1 aprobar alcance}}
  G1 --> A1[solution-architect] & TM[security-architect: threat model + SEC-xxx] & DS[devsecops-engineer: pipeline con gates] & A4[database-engineer]
  A1 & TM & DS --> G2{{G2 aprobar stack + seguridad}}
  G2 --> TL[tech-lead]
  TL --> E[ingenieros por plataforma]
  E --> CI[[gates CI: secretos, SAST, SCA, IaC, imagen, SBOM]]
  CI --> R[code-reviewer] & AS[appsec-engineer] & Q[qa-engineer]
  R & AS & Q --> PT[penetration-tester en staging]
  PT --> GO[security-architect: go/no-go] --> RM[release-manager + tech-writer + secops-engineer]
  RM --> G3{{G3 aprobar publicación}}
  G3 --> OPS[secops-engineer: CVEs, alertas, respuesta a incidentes]
```

Los agentes se llaman entre sí: orquestador → leads (`tech-lead`, `security-architect`) → ingenieros (Claude Code permite hasta ~3 niveles de anidación). El estado y los entregables viajan **por archivos** en `.factory/`, no pegados en prompts (ver skill `handoff-protocol`).

## Roles (agents/)

| Área | Agentes |
|---|---|
| Dirección | `orchestrator` |
| Descubrimiento | `market-analyst`, `product-manager`, `ux-designer`, `proposal-writer` (modo cliente) |
| Arquitectura y plan | `solution-architect`, `tech-lead` |
| Ingeniería | `web-engineer`, `backend-engineer`, `database-engineer`, `mobile-cross-engineer`, `ios-engineer`, `android-engineer`, `desktop-engineer`, `wearable-engineer`, `tv-engineer`, `game-engineer`, `ai-engineer`, `data-engineer`, `embedded-iot-engineer` |
| Calidad | `qa-engineer`, `code-reviewer` (independiente, sin Edit), `debugger` |
| **Seguridad (DevSecOps)** | `security-architect` (líder: perfil, threat model, requisitos SEC, go/no-go), `appsec-engineer` (revisión segura por slice, triage, tests de seguridad), `devsecops-engineer` (pipeline con gates, IaC, cadena de suministro), `privacy-engineer` (datos personales, DPIA, declaraciones de tiendas), `penetration-tester` (pruebas autorizadas solo en local/staging), `secops-engineer` (vulnerabilidades, monitoreo, respuesta a incidentes, divulgación) |
| Entrega | `release-manager`, `tech-writer` |

## Flujos (comandos `/software-factory:…`)

| Comando | Qué hace |
|---|---|
| `init` | Crea `.factory/` y `CLAUDE.md` del proyecto |
| `new-project <idea>` | Pipeline completo con gates G1–G3 |
| `discover` / `architect` / `build` | Fases por separado |
| `ship-feature <feature>` | Feature en proyecto existente |
| `audit-project` | Toma de control de código heredado: salud, riesgos, plan 30/60/90 |
| `review` | Revisión independiente (código + AppSec + tests; privacidad/DevSecOps si aplica) |
| `security-audit [--pentest]` | Evaluación de seguridad completa con plan 30/60/90 |
| `threat-model [feature]` | Modelo de amenazas y requisitos SEC/PRIV trazables |
| `hotfix <bug>` | Ruta rápida: causa raíz, fix mínimo, test de regresión; respuesta a incidentes si es de seguridad |
| `estimate-proposal <brief>` | Cotización y propuesta (modo cliente) |
| `market-research <tema>` | Investigación de mercado con fuentes y confianza |
| `release` | Preparación y go/no-go; publica solo con G3 |
| `status` · `retro` | Estado del proyecto · lecciones aprendidas |

Skills de conocimiento (las usan los agentes): `stack-selection`, `playbook-*` (web, backend, database, mobile-cross, ios, android, desktop, wearables, tv, game, ai, data, iot), `testing-strategy`, `secure-sdlc`, `devsecops-pipeline`, `threat-modeling`, `vuln-management`, `incident-response`, `security-checklist`, `ci-cd-playbook`, `store-release-checklist`, `prd-template`, `proposal-template`, `adr-writing`, `git-conventions`, `definition-of-done`, `handoff-protocol`.

## Hooks incluidos (hooks/hooks.json)

- **SessionStart**: reinyecta `.factory/STATE.md` al iniciar, reanudar o tras `/compact`.
- **PreToolUse Bash**: bloquea comandos catastróficos (`rm -rf /`, `curl | bash`, force-push a main, `DROP DATABASE`, `chmod -R 777`) y **pide confirmación** en acciones de producción (`terraform apply`, `npm publish`, deploys, `fastlane` de release, push a main).
- **PreToolUse Bash (`git commit`)**: si `gitleaks` está instalado, escanea los cambios en staging y bloquea el commit si hay secretos.
- **PreToolUse Bash (herramientas ofensivas)**: `nmap`, `sqlmap`, `nuclei`, ZAP, etc. contra objetivos no locales piden confirmación de que están en el alcance aprobado del pentest.
- **PreToolUse Write/Edit**: bloquea secretos (`.env` reales, llaves privadas, patrones de AWS/GitHub/Slack/Stripe/Anthropic).
- **PostToolUse Write/Edit**: formatea con el formateador del proyecto si existe (prettier, ruff/black, gofmt, rustfmt, dart format, ktlint, swiftformat).
- **SubagentStop**: bitácora en `.factory/logs/activity.jsonl`.

Requieren `bash` (en Windows: Git Bash o WSL) y `jq` o `python3` (degradan sin ellos).

## Ciclo de desarrollo seguro

La seguridad no es una fase final: cada fase tiene actividades con dueño y entregable (skill `secure-sdlc`, alineado con NIST SSDF, OWASP SAMM y ASVS/MASVS). La intensidad se ajusta al **perfil de seguridad** del proyecto (Básico, Estándar = ASVS L2 por defecto, Alto = L3), para no gastar en un landing lo mismo que en una app de pagos. Las plantillas de `templates/devsecops/` (workflow de GitHub Actions con gitleaks, semgrep, osv-scanner, trivy, actionlint/zizmor; pre-commit; Dependabot; `SECURITY.md`) se copian al proyecto con `/software-factory:init`.

## Instalación (repo privado)

Pasos completos en [`docs/publicar-github-privado.md`](docs/publicar-github-privado.md). Resumen:

```bash
gh repo create SaulNapoles/software-factory --private --source=. --push
gh auth setup-git
claude plugin marketplace add SaulNapoles/software-factory
claude plugin install software-factory@factory-hub
```

## Uso

```bash
# Como agente principal (el orquestador delega a todos los demás)
claude --agent software-factory:orchestrator

# O en una sesión normal
/software-factory:init MiApp --mode personal
/software-factory:new-project "app de finanzas personales para iOS y Android" --mode personal
/software-factory:estimate-proposal "Cliente X quiere app de pedidos para restaurantes" --region MX
```

## Personalizar

Reemplaza `TU_NOMBRE` en `plugins/software-factory/.claude-plugin/plugin.json` y `.claude-plugin/marketplace.json`. Ajusta los prompts de `agents/`, añade tus plantillas de propuesta/contrato (revisadas por tu abogado) en `skills/proposal-template`, y tus stacks preferidos en `skills/stack-selection`. Sube `version` en `plugin.json` en cada release para que los usuarios reciban la actualización.

## Límites conocidos (léelos)

- El sandbox de Claude no compila iOS/watchOS/tvOS (requieren macOS/Xcode), ni prueba dispositivos, hardware ni cuentas de tienda. Los agentes lo marcan como **UNVERIFIED LOCALLY** y dejan CI + checklist.
- Los agentes de plugin ignoran `hooks`, `mcpServers` y `permissionMode` en su frontmatter (restricción de seguridad de Claude Code): los hooks viven en `hooks/hooks.json`.
- Las reglas de tiendas y los datos de mercado cambian: los agentes están instruidos a re-verificar en fuentes oficiales y fechar todo.
- Contratos, cláusulas de PI/datos e impuestos (CFDI/IVA, etc.) requieren abogado/contador.

Más: [`docs/market-analysis.md`](docs/market-analysis.md) · [`docs/plan-de-trabajo.md`](docs/plan-de-trabajo.md) · [`docs/mcp-recomendados.md`](docs/mcp-recomendados.md)
