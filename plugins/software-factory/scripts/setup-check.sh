#!/usr/bin/env bash
# Verificador de requisitos en lenguaje sencillo. Uso: setup-check.sh [web|movil|ios|android|escritorio|todo]
# Solo lee: no instala ni cambia nada.
set -u
TARGET="${1:-web}"
OK=0; MISS=0
have() { command -v "$1" >/dev/null 2>&1; }
row() { # nombre comando para-que como-instalar
  if have "$2"; then printf '  ✅ %-16s %s\n' "$1" "$3"; OK=$((OK+1))
  else printf '  ❌ %-16s %s\n     → Cómo conseguirlo: %s\n' "$1" "$3" "$4"; MISS=$((MISS+1)); fi
}
OS="$(uname -s 2>/dev/null || echo desconocido)"
echo "Revisión de tu equipo (sistema: $OS). Esto no instala nada."
echo
echo "1) Indispensable para usar la fábrica"
row "Claude Code" claude "el programa donde trabajan los agentes" "https://code.claude.com (instalador o app de escritorio)"
row "Git" git "guarda el historial de tu proyecto" "https://git-scm.com/downloads"
row "GitHub CLI" gh "conecta con tu cuenta de GitHub sin escribir contraseñas" "https://cli.github.com"
if have jq || have python3; then printf '  ✅ %-16s %s\n' "jq/python3" "necesario para las protecciones automáticas"; OK=$((OK+1))
else printf '  ❌ %-16s %s\n     → Cómo conseguirlo: %s\n' "jq/python3" "necesario para las protecciones automáticas" "https://jqlang.org/download"; MISS=$((MISS+1)); fi
echo
echo "2) Para proyectos web (lo más sencillo para empezar)"
row "Node.js" node "ejecuta aplicaciones web modernas" "https://nodejs.org (versión LTS)"
row "Python" python3 "herramientas y backends en Python" "https://www.python.org/downloads"
row "Docker" docker "bases de datos y pruebas sin instalar nada más" "https://www.docker.com/products/docker-desktop"
echo
echo "3) Seguridad (recomendado; sin esto los agentes revisan menos en tu equipo)"
row "gitleaks" gitleaks "detecta contraseñas o llaves olvidadas en el código" "https://github.com/gitleaks/gitleaks#installing"
row "semgrep" semgrep "busca errores de seguridad en el código" "https://semgrep.dev/docs/getting-started"
row "osv-scanner" osv-scanner "revisa si las librerías tienen fallas conocidas" "https://google.github.io/osv-scanner/installation"
row "trivy" trivy "revisa contenedores y configuración de servidores" "https://trivy.dev"
case "$TARGET" in movil|android|ios|escritorio|todo)
  echo
  echo "4) Apps móviles y de escritorio"
  row "Flutter" flutter "apps para iPhone y Android con un solo código" "https://docs.flutter.dev/get-started/install"
  row "Android SDK" adb "compilar y probar apps Android" "Android Studio: https://developer.android.com/studio"
  if [ "$OS" = "Darwin" ]; then row "Xcode" xcodebuild "compilar apps para iPhone, Mac, Apple Watch y Apple TV" "App Store de tu Mac → Xcode"
  else echo "  ⚠️  iPhone/Apple: necesitas una Mac con Xcode o un servicio en la nube (Codemagic, Xcode Cloud, GitHub con Mac). En este equipo no se pueden compilar apps de Apple."; fi
  row "Rust" cargo "apps de escritorio ligeras (Tauri)" "https://rustup.rs" ;;
esac
echo
if [ "$MISS" -eq 0 ]; then echo "Todo listo ($OK de $OK). Puedes empezar con /software-factory:start"
else echo "Tienes $OK listos y $MISS por instalar. Lo del grupo 1 es obligatorio; lo demás depende de tu proyecto."; fi
exit 0
