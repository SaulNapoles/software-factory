---
name: starter-kits
description: Catalog of reusable project blueprints (landing, catalog/CMS site, booking system, internal tool/dashboard, SaaS MVP, e-commerce, mobile companion app, PWA) with default scope, stack, modules, security profile, size and accounts needed - so projects start from a proven base instead of from zero. Use at intake and architecture to cut cost and time.
disable-model-invocation: true
---

# Starter kits (reutiliza antes de diseñar)

Reutilizar es la palanca de rentabilidad más grande: menos descubrimiento, menos arquitectura, menos errores. El orquestador revisa esta lista en la fase 0. Si un kit encaja en un ≥70 %, se parte de él y solo se diseña la diferencia. **Re-verifica versiones antes de fijarlas.**

| Kit | Para qué | Tamaño | Stack por defecto | Módulos incluidos | Seguridad | Cuentas/pagos típicos |
|---|---|---|---|---|---|---|
| **landing** | Página de un negocio o producto, formulario de contacto | S | Astro + Tailwind; hosting estático (Cloudflare Pages/Netlify/Vercel) | SEO, analítica con consentimiento, formulario con antispam, WhatsApp/llamada | Básico | Dominio (~US$10–20/año); hosting gratis |
| **sitio-cms** | Sitio con contenido que el cliente edita (blog, menú, catálogo) | S | Astro o Next.js + CMS headless (Sanity/Decap/Strapi) | Editor de contenido, imágenes optimizadas, multi-idioma | Básico | Dominio; CMS con plan gratis |
| **reservas** | Reservas/citas con calendario y pagos (renta de yate, consultorio, salón) | M | Next.js + Supabase (Postgres, auth) + Stripe/Mercado Pago | Calendario y disponibilidad, pagos y anticipos, correos/WhatsApp de confirmación, panel admin | Estándar | Pasarela de pago (comisión por transacción); dominio |
| **herramienta-interna** | Panel o dashboard para un equipo (inventario, reportes, CRM simple) | S–M | Next.js o React + Supabase; o Python + Streamlit para datos | Login, roles, tablas con filtros, exportar CSV/PDF, auditoría | Estándar | Hosting/BaaS (plan gratis suele bastar) |
| **saas-mvp** | Producto con cuentas y suscripción | M | Next.js + Postgres (Supabase/Neon) + Stripe Billing | Registro y login, organizaciones/equipos, suscripciones, panel admin, emails transaccionales | Estándar | Stripe; dominio; correo transaccional |
| **ecommerce** | Tienda en línea | M | Shopify (si el cliente no necesita algo a medida) o Next.js + Medusa/Stripe | Catálogo, carrito, pagos, envíos, inventario | Estándar (evitar guardar tarjetas: usar la pasarela) | Plataforma de tienda o pasarela |
| **pwa-movil** | "App" para celular sin pasar por tiendas | S–M | Next.js/Vite PWA | Instalable, offline básico, notificaciones web | Según datos | Ninguna tienda |
| **app-movil** | App en App Store y Google Play | M–L | Flutter o React Native (Expo) + Supabase/Firebase | Login, perfil, notificaciones push, pagos de tienda si vende contenido digital | Estándar (+MASVS) | Apple US$99/año, Google Play US$25 único; Mac o CI con Mac para iOS |
| **companion-wear-tv** | Extensión a reloj o TV de una app existente | L | Nativo por plataforma (SwiftUI, Compose for Wear/TV) | Sincronización con la app principal | Según app | Cuentas de tienda + dispositivos reales para probar |

## Módulos reutilizables (construir una vez, usar siempre)
Autenticación y roles · pagos y suscripciones · notificaciones (correo/WhatsApp/push) · panel de administración · subida de archivos segura · auditoría · multi-idioma · plantillas DevSecOps (`templates/devsecops/`). Cuando la fábrica construya uno de estos módulos de forma limpia, `retro` debe proponer guardarlo como plantilla para el siguiente proyecto.

## Reglas de ahorro
1. **Comprar antes que construir** cuando el valor del cliente no está ahí (Shopify, Calendly, Stripe Checkout, CMS hechos). Construir solo lo diferencial.
2. **Web/PWA antes que app nativa**; **una base multiplataforma antes que dos nativas**; **BaaS administrado antes que servidores propios**.
3. Reloj, TV, juegos e IoT son proyectos **L**: más caros, requieren dispositivos reales y tiendas adicionales. Ofrécelos como fase 2, no en el MVP, salvo que sean el producto.
