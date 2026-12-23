---
name: playbook-web
description: Practical playbook for web apps and sites - framework choice, project structure, data fetching, forms, performance (Core Web Vitals), accessibility, SEO, PWA, testing and deployment. Use when building or reviewing browser-based UI.
disable-model-invocation: true
---

# Web playbook

## Pick the shape
- **Content/marketing, mostly static** → Astro or static Next.js; ship minimal JS; CMS if non-devs edit.
- **App with auth + dashboards** → React + Next.js (App Router) or Vite SPA + API; Vue/Nuxt or Svelte/SvelteKit are equally valid when the team prefers them.
- **Large enterprise multi-team** → Angular or a micro-frontend only if org structure demands it.
- **Offline/installable** → PWA (service worker, manifest); wrap with Capacitor only if store presence is required.

## Structure & code
- TypeScript `strict`; ESLint + Prettier; path aliases; feature-based folders (`features/<name>/{ui,api,model,tests}`), shared `ui/` primitives.
- Server state via TanStack Query/SWR or framework loaders; keep client state minimal (URL, form, UI toggles). Validate at boundaries with Zod/Valibot, share schemas with the API.
- Styling: Tailwind or CSS Modules + design tokens as CSS variables; support dark mode and `prefers-reduced-motion`.
- Forms: controlled by a form library, accessible labels/errors, server-side validation too.
- Auth: use the framework's auth library/OIDC provider; httpOnly secure cookies over localStorage tokens; CSRF protection for cookie auth.
- Env: only `PUBLIC_`/`NEXT_PUBLIC_`-style variables reach the client; never secrets.

## Performance (measure with Lighthouse CI + real-user monitoring)
Targets (good): LCP ≤ 2.5 s, INP ≤ 200 ms, CLS ≤ 0.1 at p75. Tactics: server rendering/streaming where useful, image optimization (AVIF/WebP, sizes, lazy), font subsetting + `font-display`, code splitting, avoid layout shifts, cache headers/CDN, defer third-party scripts, bundle-size budget in CI.

## Accessibility (WCAG 2.2 AA)
Semantic landmarks and headings, keyboard operability and visible focus, labels/ARIA only when native fails, contrast ≥ 4.5:1, target size ≥ 24×24 CSS px, no focus traps, announce dynamic updates, test with axe + a screen reader on key flows.

## SEO & sharing
Titles/meta/canonical, structured data when relevant, sitemap/robots, OpenGraph images, clean URLs, SSR/SSG for indexable pages.

## Security
CSP, `Strict-Transport-Security`, `X-Content-Type-Options`, sanitize any HTML (DOMPurify), SRI for third-party scripts, dependency audit in CI.

## Testing
Vitest + Testing Library for components; Playwright for login → core journey → logout across Chromium/Firefox/WebKit; visual regression on design-system components; axe in CI.

## Deploy
Vercel/Netlify/Cloudflare Pages for front-end; preview deployments per PR; environment variables per environment; error tracking (Sentry) with source maps uploaded privately.
