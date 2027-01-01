<img src="assets/logo.svg" alt="" width="72" align="right">

# Seguridad

Este plugin instala hooks que se ejecutan en tu equipo dentro de Claude Code: leen los comandos y archivos que Claude está por usar y pueden bloquearlos o pedirte confirmación.

## Reportar un problema

No abras un issue público. Usa el reporte privado de GitHub en este repositorio (**Security → Report a vulnerability**). Los arreglos se publican solo en la versión más reciente.

## Qué no cubren los hooks

- Son una red de seguridad, no un sandbox. Reconocen patrones: un comando rebuscado, un script ya guardado en disco o un archivo descargado y ejecutado después pueden evadirlos.
- Vigilan `Bash` y, si lo tienes instalado, las herramientas `run` y `run_batch` del servidor MCP [tersa](https://github.com/SaulNapoles/tersa), que es opcional. Otros servidores MCP que ejecuten comandos no pasan por ellos.
- La lista de comandos que piden confirmación no es completa. Por ejemplo, `git push --all`, `npm run deploy`, `prisma db push` o `git reset --hard` se ejecutan sin preguntar.
- Sin `jq` ni `python3` no protegen.
- La detección de secretos usa patrones conocidos. Instala `gitleaks` para ampliarla.

## Comprobar una versión

Cada versión publicada incluye un `.zip` con una [atestación de GitHub](https://docs.github.com/en/actions/concepts/security/artifact-attestations): prueba que lo generó el workflow de este repositorio y desde qué commit. No prueba que el código esté libre de errores.

```bash
gh release download v0.5.1 --repo SaulNapoles/software-factory
gh attestation verify software-factory-v0.5.1.zip --repo SaulNapoles/software-factory
```

Claude Code instala desde git y no comprueba esta atestación. Para no seguir los cambios de `main`, registra el marketplace en una versión concreta:

```bash
claude plugin marketplace add SaulNapoles/software-factory#v0.5.1
```
