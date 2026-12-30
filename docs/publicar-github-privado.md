# Publicar tu propia copia en un repositorio privado de GitHub

Solo hace falta si quieres mantener una versión modificada. Para usar la fábrica, sigue el README. Sustituye `TU-USUARIO` por tu usuario de GitHub.

Este repo es un marketplace de Claude Code (`.claude-plugin/marketplace.json`, nombre `factory-hub`) que lista el plugin `software-factory` (`plugins/software-factory/`).

## 1. Antes de subir
1. Revisa que tu nombre aparezca en `plugins/software-factory/.claude-plugin/plugin.json` y en `.claude-plugin/marketplace.json`.
2. Valida (necesita Claude Code instalado):
   ```bash
   claude plugin validate ./plugins/software-factory
   claude plugin validate .
   ```
3. Los scripts de hooks deben ser ejecutables (`chmod +x plugins/software-factory/scripts/*.sh`; git conserva el bit).

## 2. Crear el repo privado y subir
```bash
cd software-factory
git init -b main
git add .
git commit -m "feat: initial software factory plugin"
gh auth login                      # una sola vez
gh repo create TU-USUARIO/software-factory --private --source=. --push
```

## 3. Instalar en tu máquina (y en las de tu equipo)
```bash
gh auth setup-git                  # guarda credenciales HTTPS para git
claude plugin marketplace add TU-USUARIO/software-factory
claude plugin install software-factory@factory-hub
```
Claude Code clona con las credenciales que ya tenga tu máquina (SSH con llave cargada en `ssh-agent`, o HTTPS vía credential helper). No tiene token propio y `marketplace.json` no guarda ninguno. Sin llave SSH de GitHub: `export CLAUDE_CODE_PLUGIN_PREFER_HTTPS=1`.

Dentro de una sesión: `/plugin marketplace add TU-USUARIO/software-factory` y `/plugin install software-factory@factory-hub`.

## 4. Actualizaciones
- Cada release: **sube `version`** en `plugin.json` (con `version` fijo, los usuarios no reciben commits nuevos hasta que cambie) y haz push. Alternativa: omite `version` y los usuarios siguen tus commits.
- Los usuarios actualizan con `claude plugin marketplace update factory-hub` y `claude plugin update software-factory@factory-hub`, o activan **Enable auto-update** en `/plugin` → Marketplaces. Para repos privados el auto-update necesita credenciales guardadas (`gh auth setup-git`); un `GITHUB_TOKEN` solo funciona a través de un credential helper como el de `gh`.
- Canales stable/latest: dos marketplaces con distinto `name` apuntando a ramas distintas, o `#<rama>` al añadir (`TU-USUARIO/software-factory#stable`).

## 5. Compartir con un proyecto o equipo
```bash
claude plugin marketplace add TU-USUARIO/software-factory --scope project
```
Haz commit del `.claude/settings.json` que genera: cada compañero que confíe en la carpeta recibe el marketplace registrado.

## 6. Etiquetado de versiones (recomendado)
```bash
git tag vX.Y.Z && git push origin vX.Y.Z
```

## Problemas comunes
| Síntoma | Causa / solución |
|---|---|
| `Plugin not found in marketplace` | El `name` de la entrada y el de `plugin.json` deben ser iguales (`software-factory`). |
| Falla el clon de repo privado | Sin credenciales no interactivas: `gh auth login && gh auth setup-git`, o carga tu llave SSH en `ssh-agent`. |
| No llegan cambios nuevos | No cambiaste `version`, o no ejecutaste `marketplace update`. |
| Los hooks no corren | Falta `bash` (Windows: Git Bash/WSL) o el script no es ejecutable. |

Fuentes oficiales: documentación de Claude Code → *Create a marketplace*, *Host and maintain a marketplace*, *Plugins reference*.
