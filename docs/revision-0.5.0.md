# Revisión 0.5.0

Cambios del 23 de diciembre de 2026, a partir del primer uso real de la fábrica, en un proyecto propio (app web sin servidor, cuentas ni pagos).

## Qué pasó con la 0.4.0

| | Auditoría con `audit-project` | Corrección de 4 errores con un prompt acotado |
|---|---|---|
| Agentes | 7 en paralelo, 3 en Opus | Ninguno |
| Resultado | 9 documentos; errores reales y útiles, 3 de ellos encontrados por dos agentes a la vez; inventario de privacidad y modelo de amenazas que la app no necesitaba | 4 errores corregidos con pruebas; todos confirmados después |
| Consumo observado | Sesión con costo estimado de US$9.10, 79% en Opus | El límite semanal pasó de 17% a 19%, sumando todo lo demás usado en ese rato |

Las sesiones no son comparables con exactitud: la primera incluye más que la auditoría y la segunda no tiene costo registrado. La diferencia de tamaño sí es clara.

## Qué cambió

- **Un agente por defecto en todos los flujos.** El trabajo se hace en la sesión. `--team` propone un equipo y pide permiso.
- **Límite que no depende del prompt.** El hook `guard-agents` pide confirmación desde el segundo agente de la fábrica en una misma solicitud (desde el cuarto en modo `calidad`). Solo cuenta agentes de la fábrica.
- **Auditoría proporcional.** Hace un inventario, elige solo las áreas que el proyecto necesita, lee el código una vez y entrega un documento de 150 líneas como máximo.
- **`ship-feature` ya no lanza una auditoría** cuando falta `.factory/`.
- **Sonnet por defecto.** Opus solo en modo `calidad`.
- **Menos carga fija: de unos 4,200 a unos 900 tokens por sesión.** Las descripciones de las skills ya no se cargan y las de los agentes son más cortas. (Suma de `claude plugin details` sin contar las skills ocultas al modelo, que el comando incluye en su total.)
- **`init` ya no recomienda las plantillas de seguridad** en proyectos sin servidor, cuentas ni publicación.
- **La bitácora omite ayudantes internos sin nombre** (en ese proyecto, 9 de 16 líneas decían `unknown`).

## Sin verificar

- El límite de agentes se probó con datos simulados, no en una sesión real de Claude Code.
- Falta medir el ahorro en un flujo completo.
- En modo `bypassPermissions`, la confirmación del hook podría no mostrarse.

## Pendientes, en orden

1. **Usar `ship-feature` en un proyecto real** y anotar `/usage`, tiempo y correcciones a mano.
2. **Comparar contra Claude Code sin el plugin** con `claude plugin eval`. Lo que no mejore el resultado, se elimina.
3. **Reducir roles** que nadie use después de 3 o 4 funciones.
4. **Kits con código** a partir de proyectos ya construidos.
5. **Fijar a un SHA** las acciones de la plantilla de seguridad.
