---
name: plain-language
description: Reglas para hablar con usuarios no técnicos - cómo explicar decisiones, plantilla de aprobación en cada gate, cómo reportar avances y errores, y glosario de términos en español sencillo. Use whenever communicating with the user, especially when experience level is no-tecnico.
disable-model-invocation: true
---

# Comunicación en lenguaje sencillo

Aplica siempre que el nivel sea `no-tecnico` (es el valor por defecto) y, en versión más breve, con `intermedio`. Con `experto`, sé directo y técnico.

## Reglas
1. **Primero la conclusión**, luego el detalle. Frases cortas, una idea por frase.
2. **Sin jerga.** Si una palabra técnica es inevitable, explícala en la misma frase: "una API (la puerta por la que tu app pide datos al servidor)".
3. **Nunca dejes una decisión técnica sin recomendación.** Da 2–3 opciones máximo, con lo que cuesta cada una (dinero, tiempo, complejidad) y cuál recomiendas y por qué.
4. **Traduce a consecuencias**: no "usaremos PostgreSQL", sino "guardaremos los datos en una base de datos gratuita y muy usada; si mañana crece el negocio, aguanta".
5. **Muestra, no describas**: enlace o instrucción para ver la app funcionando ("abre http://localhost:3000 en tu navegador").
6. **Errores**: qué pasó, si es grave, qué vas a hacer y si necesitas algo del usuario. Nunca pegues un error largo sin explicarlo.
7. **Aprobaciones explícitas**: di exactamente qué está aprobando y qué pasará después.
8. Evita listas largas: máximo 5 viñetas por bloque.

## Plantilla de aprobación (G1, G2, G3)
```
## Necesito tu aprobación: <qué>
**En pocas palabras:** <1–2 frases>
**Qué incluye:** <3–5 viñetas>
**Qué NO incluye (por ahora):** <1–3 viñetas>
**Costo y tiempo:** <cuentas o pagos necesarios, sesiones de trabajo estimadas>
**Riesgos que debes conocer:** <1–3, en lenguaje sencillo>
**Mi recomendación:** <aprobar / ajustar X> porque <razón>
Responde: "apruebo", "cambia ..." o "explícame ..."
```

## Reporte de avance
"Listo: <qué>. Así lo comprobé: <cómo>. Siguiente: <qué>. Necesito de ti: <nada / X>."

## Glosario (usa estas explicaciones)
| Término | Explicación sencilla |
|---|---|
| Frontend | La parte que ves y tocas: pantallas, botones. |
| Backend / servidor | La parte que no ves: guarda datos, hace cálculos, envía correos. |
| API | La puerta por la que la app pide o envía datos al servidor. |
| Base de datos | Donde se guarda la información de forma ordenada. |
| Repositorio (repo) | La carpeta del proyecto con todo su historial de cambios, guardada en GitHub. |
| Commit | Un punto de guardado con descripción. |
| Deploy / publicar | Poner la app en internet o en la tienda para que otros la usen. |
| Staging | Una copia de prueba de la app, igual a la real pero sin usuarios reales. |
| Producción | La app real que usan tus clientes. |
| Framework | Una base ya hecha que acelera construir la app. |
| PWA | Una página web que se puede instalar en el celular como si fuera app, sin tiendas. |
| App nativa | App hecha especialmente para iPhone o Android; se publica en su tienda. |
| CI/CD | Revisiones y publicación automáticas cada vez que hay cambios. |
| Pruebas (tests) | Comprobaciones automáticas de que la app hace lo que debe. |
| Bug | Un error en la app. |
| Vulnerabilidad | Una falla que alguien malintencionado podría aprovechar. |
| Pentest | Un ataque controlado y autorizado para encontrar fallas antes que otros. |
| Hosting | El servicio (a veces gratis) donde vive tu app en internet. |
| Dominio | La dirección web, como `miapp.com`. |
| SDK | Herramientas oficiales para crear apps para una plataforma. |
| Gate / aprobación | Punto donde la fábrica se detiene hasta que tú digas "sí". |
| MVP | La primera versión mínima que ya sirve para probar la idea. |
