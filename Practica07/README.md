# Práctica 07 · Flutter a Google Play Store

Infografía en 9 pasos y 3 fases para publicar una app de Flutter en Google Play, con un mapa del proceso hecho con Archify.

[**Abrir la infografía en GitHub Pages →**](https://fariasdgs.github.io/Practicas_Integradora_230389/Practica07/) · [Mapa Archify](https://fariasdgs.github.io/Practicas_Integradora_230389/Practica07/artifacts/despliegue.archify.html)

[![Infografía de Flutter a Google Play, con el mapa de Archify integrado](artifacts/pagina.light.png)](https://fariasdgs.github.io/Practicas_Integradora_230389/Practica07/)

Capturas: [tema oscuro](artifacts/pagina.dark.png) · [móvil](artifacts/pagina.mobile.png)

## Proceso

1. **Cuenta** de Play Console: pago único y verificación. Si es personal y nueva, exige prueba cerrada (12 testers, 14 días).
2. **Preparar**: `applicationId` propio, icono, `version: 1.0.0+1` en `pubspec.yaml`.
3. **Firmar**: llave de subida con `keytool`, `android/key.properties` fuera de Git y `signingConfigs` en Gradle.
4. **Compilar**: `flutter build appbundle --release --obfuscate --split-debug-info=build/symbols`.
5. **Ficha y políticas** en Play Console: textos, gráficos, privacidad, clasificación, seguridad de datos.
6. **Pruebas** interna y cerrada, luego **producción** con **revisión** de Google.
7. **Actualizar**: sube el `versionCode`, recompila y publica de nuevo.

## Archivos

| Archivo | Contenido |
| --- | --- |
| [index.html](index.html) | Infografía vertical: fases, pasos con esquemas, comandos copiables y el mapa Archify integrado |
| [VALIDACION.md](VALIDACION.md) | Resultados y huellas de los artefactos |
| [JSON Archify](artifacts/despliegue.archify.json) | Especificación del flujo (`workflow` v2, `showcase`) |
| [Mapa Archify](artifacts/despliegue.archify.html) | HTML generado por `deliver` |
| [Recibo de entrega](artifacts/despliegue.archify.delivery.json) | Salida de `deliver` |
| [Comprobación visual](artifacts/despliegue.archify.visual-check.json) | Evidencia de navegador, 4 tamaños |

## Reconstrucción

Sustituye `/ruta/a/archify` por la habilidad instalada:

```sh
node /ruta/a/archify/bin/archify.mjs validate workflow Practica07/artifacts/despliegue.archify.json --quality showcase --json
node /ruta/a/archify/bin/archify.mjs deliver workflow Practica07/artifacts/despliegue.archify.json Practica07/artifacts/despliegue.archify.html --quality showcase --json
node /ruta/a/archify/bin/archify.mjs visual-check Practica07/artifacts/despliegue.archify.html --json
```

Rama de trabajo: `practica07`.

## Fuentes

- [Flutter · Build and release an Android app](https://docs.flutter.dev/deployment/android)
- [Play Console · Requisitos de prueba para cuentas personales nuevas](https://support.google.com/googleplay/android-developer/answer/14151465)
- [Flutter · Obfuscate Dart code](https://docs.flutter.dev/deployment/obfuscate)

[← Volver al índice de prácticas](../README.md)
