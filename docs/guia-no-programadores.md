# Guía para personas que no programan

Esta guía es para ti si **nunca has programado** o lo has hecho poco. No necesitas entender código para usar la fábrica. Sí necesitas seguir los pasos con calma, leer lo que te pregunta y aprobar o pedir cambios.

> **Lo más importante:** la fábrica hace el trabajo técnico, pero **tú eres quien decide**. Se detiene tres veces para pedirte permiso y siempre te da una recomendación. Si no entiendes algo, escribe "explícame" y te lo explicará con palabras sencillas.

---

## 1. Qué puedes lograr (y qué no) sin saber programar

| Puedes hacerlo con confianza | Se puede, pero con más cuidado | Mejor con ayuda de un desarrollador |
|---|---|---|
| Páginas web de negocio (landing) | Apps para celular en App Store y Google Play | Proyectos con pagos complejos, salud o finanzas reguladas |
| Sitios con contenido que tú editas | Sistemas de reservas con pagos | Apps para reloj, TV, juegos o aparatos (IoT) |
| Herramientas internas sencillas (inventario, reportes) | Productos con cuentas de usuario y suscripciones | Arreglar problemas graves en una app que ya usan muchos clientes |
| "Apps" web que se instalan en el celular (PWA) | Cotizar y entregar proyectos a clientes | Firmar contratos con responsabilidades técnicas importantes |

**Recomendación:** empieza con un proyecto **web** pequeño y personal. No necesitas Mac, no pagas tiendas y ves resultados en una sola sesión.

---

## 2. Lo que necesitas antes de empezar

### Cuentas
1. **Cuenta de Claude con plan de pago** (Pro, Max, Team o Enterprise). El plan gratuito no incluye Claude Code. Si vas a hacer proyectos grandes, el plan Max rinde más.
2. **Cuenta de GitHub** (gratis) en https://github.com. Activa la verificación en dos pasos en *Settings → Password and authentication*.
3. **Solo si vas a publicar apps de celular**: Apple Developer (US$99 al año, para iPhone) y Google Play Console (US$25 una vez, para Android). **No las compres al inicio**; la fábrica te avisará cuándo hagan falta.

### Computadora
- Windows 10 o más nuevo, Mac con macOS 13 o más nuevo, o Linux. Mínimo 4 GB de RAM (8 GB o más se siente mejor).
- Para apps de iPhone se necesita una **Mac** o un servicio en la nube que preste una. Para empezar con web no la necesitas.

---

## 3. Instalación paso a paso

Vas a escribir algunos comandos en la **Terminal** solo una vez. La Terminal es una ventana donde escribes instrucciones en vez de hacer clic. **Copia y pega cada línea tal cual**, presiona Enter y espera a que termine antes de la siguiente.

**Cómo abrir la Terminal:**
- **Mac:** presiona `Cmd + Espacio`, escribe `Terminal` y presiona Enter.
- **Windows:** primero instala **Git for Windows** desde https://git-scm.com/download/win con todas las opciones por defecto. Después abre el menú Inicio, busca **Git Bash** y ábrelo. Usa Git Bash para todo lo de esta guía.
- **Linux:** busca "Terminal" en tus aplicaciones.

### Paso 1. Instala Claude Code
Opción fácil: descarga la **app de escritorio de Claude** desde https://claude.com/download. Trae Claude Code integrado en la pestaña **Code**.

Además, para registrar la fábrica, instala la versión de Terminal (una sola vez):
- **Mac / Linux / Git Bash:**
  ```
  curl -fsSL https://claude.ai/install.sh | bash
  ```
- **Windows (PowerShell):**
  ```
  irm https://claude.ai/install.ps1 | iex
  ```
Cierra la Terminal, ábrela de nuevo y comprueba:
```
claude --version
```
Si ves un número de versión, está listo. Después escribe `claude` y sigue las instrucciones en el navegador para iniciar sesión con tu cuenta de Claude. Para salir, escribe `/exit`.

### Paso 2. Instala GitHub CLI e inicia sesión
- **Mac:** si tienes Homebrew, `brew install gh`; si no, descarga el instalador en https://cli.github.com.
- **Windows:** descarga el instalador en https://cli.github.com.
- **Linux (Ubuntu):** `sudo apt install gh`.

Luego:
```
gh auth login
```
Responde: **GitHub.com → HTTPS → Yes → Login with a web browser**. Copia el código que aparece, pégalo en la página que se abre y autoriza. Después:
```
gh auth setup-git
```

### Paso 3. Sube la fábrica a tu GitHub (privado)
1. Descomprime `software-factory.zip` en tu carpeta de Documentos.
2. Abre los archivos `plugins/software-factory/.claude-plugin/plugin.json` y `.claude-plugin/marketplace.json` con un editor de texto (Bloc de notas o TextEdit en modo texto plano) y revisa que aparezca tu nombre. Guarda.
3. En la Terminal:
```
cd ~/Documents/software-factory
git init -b main
git add .
git commit -m "fabrica de software"
gh repo create software-factory --private --source=. --push
```
> Aunque tu sistema muestre la carpeta como "Documentos", en la Terminal se llama `Documents`. Si `git commit` te pide nombre y correo, ejecuta `git config --global user.name "Tu Nombre"` y `git config --global user.email "tu@correo.com"` y repite el commit.

### Paso 4. Instala la fábrica en Claude Code
Sustituye `SaulNapoles` por tu usuario de GitHub (puedes verlo con `gh api user --jq .login`):
```
claude plugin marketplace add SaulNapoles/software-factory
claude plugin install software-factory@factory-hub
```
Comprueba:
```
claude plugin list
```
Debe aparecer `software-factory@factory-hub` como **enabled**. Como la Terminal y la app de escritorio comparten la configuración, la fábrica también aparecerá en la app.

### Paso 5. Configura tu nivel
La primera vez, Claude Code te pide dos opciones de la fábrica. También puedes cambiarlas después en `/config`:
- **Tu nivel técnico:** elige `no-tecnico`. Así todo se te explica sin jerga.
- **Modo de costo:** `equilibrado` es lo recomendado; usa `ahorro` si tu plan se acaba rápido.

---

## 4. Tu primer proyecto

1. Crea una carpeta para el proyecto. En la Terminal:
   ```
   mkdir ~/Documents/mi-primer-proyecto
   ```
2. Ábrela en Claude Code:
   - **App de escritorio:** pestaña **Code** → elige la carpeta `mi-primer-proyecto`.
   - **Terminal:** `cd ~/Documents/mi-primer-proyecto` y luego `claude`.
3. Escribe:
   ```
   /software-factory:start
   ```
4. El asistente revisa tu computadora, te hace unas preguntas (casi todas de opción múltiple, con una opción recomendada) y te dice qué conviene construir, qué cuesta y qué hará primero.

### Ejemplo de lo que puedes escribir
> "Quiero una página web para la cafetería de mi familia, con fotos, precios, un formulario para pedir fechas y un botón de WhatsApp."

La fábrica la clasificará como proyecto **pequeño (S)**, usará el kit *landing* o *reservas* y te pedirá aprobar el alcance antes de construir.

---

## 5. Las tres aprobaciones (gates)

| Momento | Qué te muestra | Qué deberías revisar | Qué responder |
|---|---|---|---|
| **G1 · Alcance** | Qué se va a construir en la primera versión y qué no | ¿Resuelve el problema? ¿Falta algo indispensable? ¿Sobra algo? | "apruebo", "cambia …" o "explícame …" |
| **G2 · Tecnología y seguridad** | Con qué se construye, cuánto cuesta mantenerlo y qué riesgos tiene | ¿Los costos mensuales son aceptables? ¿Entiendes los riesgos? | Sigue la recomendación si no tienes una razón para cambiarla |
| **G3 · Publicación** | La app lista, pruebas hechas y qué se publicará y dónde | Pruébala tú mismo con el enlace que te da. ¿Funciona lo importante? | "apruebo publicar" solo cuando estés conforme |

En proyectos pequeños, G1 y G2 pueden aparecer juntas.

**Otras veces que te pedirá permiso:** antes de instalar programas, de borrar archivos importantes, de publicar en internet o tiendas, de subir cambios a la rama principal y de cualquier prueba de seguridad agresiva. Si no estás seguro, responde "no, explícame qué hace".

---

## 6. Comandos que más usarás

| Escribe | Para |
|---|---|
| `/software-factory:start` | Empezar algo nuevo con el asistente (recomendado) |
| `/software-factory:status` | Ver en qué va tu proyecto |
| `/software-factory:quick "…"` | Cambios pequeños: un texto, un color, un error sencillo |
| `/software-factory:ship-feature "…"` | Agregar una función nueva |
| `/software-factory:setup-check` | Ver qué tienes instalado y qué falta |
| `/software-factory:hotfix "…"` | Algo dejó de funcionar en la app publicada |
| `/usage` | Cuánto de tu plan de Claude llevas usado |
| `/exit` | Salir (todo queda guardado en `.factory/`) |

Al día siguiente, abre la misma carpeta, escribe `/software-factory:status` y continúa.

---

## 7. Consejos para gastar menos y obtener mejores resultados

1. **Sé específico.** "Agrega un botón de WhatsApp verde abajo a la derecha con el número 662…" funciona mejor y cuesta menos que "mejora la página".
2. **Empieza pequeño.** Primero la versión mínima; luego mejoras con `ship-feature`.
3. **Trabaja con un solo agente**, que es lo normal en todos los comandos. Usa `quick` para cambios chicos y `--team` solo cuando el proyecto lo justifique: cada agente extra gasta uso aparte.
4. **Web antes que app de tienda.** Más barato, más rápido, sin Mac ni cuotas.
5. **Revisa `/usage`** al terminar cada fase. Si tu plan se agota pronto, cambia el modo a `ahorro` en `/config`.
6. **Detén lo que no va bien.** Presiona `Esc` si ves que va por mal camino y explica qué quieres.
7. **Una conversación por tema.** Para algo distinto, empieza una sesión nueva (`/clear`); el estado del proyecto no se pierde.

---

## 8. Si algo sale mal

| Ves esto | Qué significa | Qué hacer |
|---|---|---|
| `command not found: claude` | La Terminal no encuentra Claude Code | Cierra y abre la Terminal; si sigue, repite el Paso 1 |
| `Plugin not found` o error al instalar | El nombre o el acceso al repo están mal | Revisa `SaulNapoles`; ejecuta `gh auth setup-git` y repite el Paso 4 |
| "Blocked by software-factory guard" | Una protección detuvo algo peligroso (contraseñas en el código, borrar todo…) | Es buena señal. Pregunta "¿qué bloqueaste y por qué?" |
| "UNVERIFIED LOCALLY" | No se pudo probar en tu computadora (falta una herramienta o una Mac) | Pregunta "¿qué me falta para verificarlo?" o usa `/software-factory:setup-check` |
| "You've hit your limit" | Se agotó el uso de tu plan por ahora | Espera a que se renueve o cambia a modo `ahorro`; nada se pierde |
| No entiendes una pregunta | — | Escribe "explícame como si no supiera nada de programación" |

---

## 9. Si vas a cobrar por proyectos

- Empieza con proyectos **S** (landing, sitios, herramientas internas). Es donde la fábrica te da más ventaja y menos riesgo.
- Para proyectos **M o L** de clientes, **contrata una revisión técnica** de un desarrollador antes de G3 (unas horas). Inclúyela en tu precio. Protege tu reputación y la del cliente.
- Las **cuentas de tienda, dominio y hosting deben estar a nombre del cliente**; tú eres invitado.
- Usa `/software-factory:estimate-proposal` para cotizar, y que un abogado y un contador revisen contratos y facturación antes del primer cliente.
- Lee `docs/market-analysis.md` para ver qué servicios se demandan y a qué precios.

---

## 10. Glosario rápido

**Terminal:** ventana donde escribes instrucciones. **Repositorio:** la carpeta del proyecto con su historial, guardada en GitHub. **Commit:** un punto de guardado. **Publicar (deploy):** poner la app en internet o en una tienda. **Staging:** copia de prueba de la app. **Producción:** la app real que usan tus clientes. **Hosting:** donde vive tu app en internet. **Dominio:** la dirección web (miapp.com). **PWA:** página web que se instala como app. **App nativa:** app de tienda hecha para iPhone o Android. **Bug:** error. **Vulnerabilidad:** falla que alguien podría aprovechar. **MVP:** primera versión mínima útil. **Gate:** punto donde la fábrica espera tu aprobación.
