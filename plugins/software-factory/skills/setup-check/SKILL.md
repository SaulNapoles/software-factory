---
name: setup-check
description: Revisa en lenguaje sencillo qué tienes instalado y qué te falta para el tipo de proyecto que quieres hacer, sin instalar nada.
argument-hint: "[web | movil | ios | android | escritorio | todo]"
disable-model-invocation: true
---

1. Ejecuta `"${CLAUDE_PLUGIN_ROOT}/scripts/setup-check.sh" ${ARGUMENTS:-web}` y muestra el resultado.
2. Explica en lenguaje sencillo: qué es obligatorio, qué es opcional y para qué sirve cada cosa que falta.
3. Para lo que falte, da los pasos de instalación para el sistema operativo del usuario (Windows, Mac o Linux), uno por línea, listos para copiar. Ofrece hacerlo tú, pero **no instales nada sin permiso explícito**.
4. Si el usuario quiere apps de iPhone y no tiene Mac, explica las alternativas (Mac prestada o rentada, servicios en la nube como Codemagic o Xcode Cloud) y que no es necesario para empezar con una versión web.
