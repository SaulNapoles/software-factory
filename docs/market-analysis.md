# Análisis de mercado (corte: 20-nov-2026)

**Cómo leerlo:** cada dato tiene fuente y fecha; la confianza es Alta/Media/Baja. Los porcentajes de "market share" de frameworks vienen de fuentes secundarias con metodología débil: úsalos como orden de magnitud, no como cifra exacta. Los agentes `market-analyst` deben repetir y fechar esta investigación para cada cliente o nicho.

## 1. Qué stacks pide el mercado

| Señal | Dato | Fuente | Confianza |
|---|---|---|---|
| Lenguajes | JavaScript ≈66 % y Python ≈58 % (+7 pts interanual) en la encuesta 2025 | Stack Overflow Developer Survey 2025 | Alta |
| TypeScript | Lenguaje más usado en GitHub en ago-2025 (supera a Python y JS) | GitHub Octoverse 2025 (citado por varios resúmenes) | Media-Alta |
| Base de datos | PostgreSQL más usada (≈56 %) y más admirada desde 2023 | Stack Overflow 2025 | Alta |
| Infra | Docker herramienta más usada (≈71 %) | Stack Overflow 2025 | Alta |
| Web | Node.js y React lideran tecnologías web | Stack Overflow 2025 | Alta |
| Cross-mobile | Flutter y React Native dominan; cifras de cuota discrepan (Flutter ≈46 % vs RN ≈35–42 % según fuente) y Kotlin Multiplatform crece en empresas | varios blogs y análisis de Appfigures | Baja en %, Alta en "ambos son mainstream" |
| Desktop | Electron sigue siendo el estándar maduro; Tauri 2 es opción creíble para apps nuevas ligeras (instaladores mucho menores) | comparativas 2026 (tech-insider, BetterStack, PkgPulse) | Media |
| Wear OS | Plataforma Android con superficies propias (tiles, complications); guía oficial de desarrollo por fases | Android Developers Blog (ago-2025) | Alta |

**Implicación para la fábrica:** defaults en TypeScript + PostgreSQL + React/Next.js para web y APIs; Flutter o React Native/Expo para móvil cuando la plataforma nativa no es el producto; Swift/Kotlin nativos para wearables, TV y apps muy ligadas al SO; Tauri para desktop nuevo y Electron cuando haya código web/Node existente o necesidad de render uniforme. Todo está codificado en el skill `stack-selection`.

## 2. Restricciones de tiendas que impactan alcance y fechas (verificadas nov-2026)

- **Apple:** desde el 28-abr-2026 las subidas a App Store Connect deben compilarse con Xcode 26+ y los SDK 26 (iOS, iPadOS, tvOS, visionOS, watchOS); nuevo sistema de clasificación por edad desde el 31-ene-2026. Fuente: Apple Developer, *Upcoming Requirements*. Confianza Alta.
- **Google Play:** desde el 31-ago-2026 apps nuevas y actualizaciones deben apuntar a Android 16 (API 36), con posibles extensiones; apps existentes deben apuntar a API 35+ para seguir visibles a usuarios nuevos en Android más recientes; Wear OS/Automotive API 35 y TV/XR API 34 según la página de Google (jul-2026). Fuente: Google Play Help Center. Confianza Alta (re-verificar cada año).
- **Consecuencia comercial:** el mantenimiento anual de target API/SDK es un **servicio recurrente vendible** (retainer) y un riesgo si el cliente tiene apps abandonadas.

## 3. Mercado de servicios y precios (referencia México/LatAm)

| Dato | Valor | Fuente | Confianza |
|---|---|---|---|
| Senior en México | US$33–45/h (P25–P75), hasta ≈US$65/h los "strong senior" (contratos verificados, ago-2026) | Lemon.io rate calculator | Media-Alta |
| Bandas LatAm | Junior $20–40, mid $40–70, senior $70–100+ US$/h | HireInSouth 2026 | Media |
| Agencias en México | mid-level ≈US$45–65/h; listados de agencias $40–99/h | Axented, DesignRush | Media-Baja |
| Prima por especialidad | IA/ML, DevSecOps y cloud-native cobran 20–40 % más que full-stack general | ParallelStaff 2026 | Media |
| IA y precios | ≈90 % de los proveedores mantuvo o subió tarifas a inicios de 2026; proyectos "AI-powered" con prima ≈1.25–1.7× | FullStack / GoodFirms | Media |
| Demanda | Fintech en México: ≈6,000 nuevos empleos proyectados en H1-2026 (70 % B2B fintech, pagos, préstamos) | Finnovista Fintech Radar 2026 (citado por Alcor) | Media |
| Cómo compran | Los compradores evalúan si el socio es "AI-native" con **metodología documentada y artefactos en el repo**, no solo "AI-assisted"; recomiendan cotizar por entregable, no por asiento | HatchWorks, OutsourceAccelerator | Media |

**Implicaciones para tu negocio**
1. **Diferenciador real:** `.factory/` (PRD, ADRs, plan, reportes, trazabilidad US→test) ES la metodología auditable que los compradores piden. Véndelo como "SDLC documentado, con compuertas humanas".
2. **Precio por entregable/outcome** (milestones con criterios de aceptación), no por horas ahorradas por IA: el mercado no bajó tarifas, y comparará contra agencias de $45–99/h.
3. **Nichos con demanda y márgenes:** fintech B2B, integración de IA/LLM, modernización y mantenimiento (target-API, seguridad), apps multiplataforma con watch/TV (poca competencia con calidad).
4. **Servicios recurrentes:** retainer de mantenimiento, actualización anual de SDK/target API, monitoreo, soporte.
5. **Riesgo a gestionar:** calidad y responsabilidad. La fábrica no sustituye revisión humana en G1–G3, ni abogado/contador, ni pruebas en dispositivos reales.

## 4. Seguridad como servicio y como requisito (verificado nov-2026)
- **EU Cyber Resilience Act**: desde el 11-sep-2026 los fabricantes de productos con elementos digitales en la UE (incluye apps y software, aunque la empresa esté fuera de la UE) deben reportar vulnerabilidades explotadas activamente e incidentes graves: alerta temprana en 24 h y notificación en 72 h vía la plataforma única de ENISA; el resto de obligaciones aplica desde el 11-dic-2027. Multas por incumplir el reporte de hasta €15 M o 2.5 % de facturación. Confianza Alta (Comisión Europea, NCSC Irlanda, despachos legales).
- **OWASP Top 10:2025**: Broken Access Control sigue #1; Security Misconfiguration sube a #2; nuevas categorías Software Supply Chain Failures (#3) y Mishandling of Exceptional Conditions (#10). Confianza Alta (OWASP).
- **Implicación**: clientes que venden a Europa o empresas medianas necesitan SBOM, gestión de vulnerabilidades y respuesta a incidentes documentadas; la factoría puede venderlo como **auditoría de seguridad**, **implantación DevSecOps** y **retainer de vulnerabilidades**, con la evidencia que generan los gates.

## 5. Límites de esta investigación
Se hicieron búsquedas web y lectura de documentación oficial el 20-nov-2026; no hay acceso a Statista/Gartner de pago ni a datos de tu región específica (Sonora/noroeste de México, clientes locales vs. nearshore EE. UU.). Recomendación: antes de fijar tarifas, ejecuta `/software-factory:market-research "servicios de desarrollo de software en <tu región/segmento>"` y valida con 5–10 conversaciones con clientes potenciales.

## Fuentes
- Stack Overflow Developer Survey 2025 — survey.stackoverflow.co/2025/technology
- Apple Developer, Upcoming Requirements — developer.apple.com/news/upcoming-requirements
- Google Play Help, Target API level requirements — support.google.com/googleplay/android-developer/answer/11926878
- Android Developers Blog, Building experiences for Wear OS (26-ago-2025)
- Lemon.io, Software Developer Rate in Mexico 2026 — lemon.io/rate-calculator/mexico
- FullStack, Nearshore Engineering Economics 2026 — fullstack.com
- HireInSouth, Nearshore Development Costs 2026 — hireinsouth.com
- ParallelStaff, Nearshore cost 2026; Axented, Custom software development in Mexico
- Appfigures, "React Native's New Rival Is Quietly Eating Its Lunch" (dic-2025)
- tech-insider.org (React Native vs Flutter; KMP vs Flutter vs RN; Tauri vs Electron 2026), BetterStack (Tauri vs Electron vs Deno Desktop, jul-2026), PkgPulse (Electron vs Tauri 2026)
- HatchWorks, Nearshore software development guide; Alcor, Nearshore software development from Mexico (Finnovista)
- Comisión Europea, CRA reporting obligations (digital-strategy.ec.europa.eu/en/policies/cra-reporting); NCSC Irlanda; Goodwin, Steptoe, Womble Bond Dickinson (sep-2026)
- OWASP Top 10:2025 (owasp.org/Top10/2025); Invicti, SecurityWeek (nov-2025)
- Claude Code docs: Plugins reference, Create/Host a marketplace, Subagents (code.claude.com/docs)
