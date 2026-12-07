# 🎬 Cinemapedia

**Práctica 06 · Desarrollo Móvil Integral**

Al Farias Leyva · Matrícula 230389

Explora películas y series por país, consulta sus fichas y guarda tus favoritas. Cinemapedia está hecha con Flutter y usa el catálogo de The Movie Database (TMDB).

## Demo en Appetize

**[▶ Abrir Cinemapedia en Appetize](https://appetize.io/app/b_fhf5fu2rfifymzb7wdguvh7dnu?device=pixel7&osVersion=13.0&toolbar=true)**

Dispositivo de la demo en el navegador · **Pixel 7 con Android 13**.

## Qué puedes hacer

| Función | Qué encontrarás |
| --- | --- |
| 🎞️ **Películas y series** | Cartelera, títulos populares y recomendaciones del país seleccionado. |
| 🔎 **Búsqueda y fichas** | Busca por título y consulta sinopsis, reparto, puntuación, clasificación y tráileres. |
| ⭐ **Favoritos** | Guarda películas y series en listas separadas. |
| 🔔 **Notificaciones** | Prueba un aviso local desde **Menú → Notificaciones**. |

[Ejecutar en local](#ejecutar-en-local) · [Arquitectura](#arquitectura) · [Cuenta y servidor local](#cuenta-y-servidor-local)

## Ejecutar en local

En esta carpeta, configura `.env` con `THE_MOVIEDB_KEY=tu_clave_de_tmdb` y ejecuta:

```sh
flutter pub get
flutter run
```

## Navegación y gestos

- **Inicio** reúne el carrusel y las listas temáticas. Las flechas avanzan y retroceden, y el doble toque lleva al principio o al final del carrusel.
- **Populares** muestra el catálogo en cuadrícula. Las listas cargan la página siguiente al acercarte al final.
- **Favoritos** conserva las películas y series guardadas en listas separadas. Si la lista está vacía, puedes abrir la búsqueda desde la misma pestaña.
- Abre el menú con el botón de la izquierda o deslizando desde el borde. **Series** aparece justo debajo de **Inicio**. Para volver al catálogo de películas, elige **Inicio** desde ese menú. La app recuerda tu selección.

## Países e idiomas

La bandera y **Configuración → Idioma** cambian la región y el idioma del catálogo:

| Bandera | País | Consulta TMDB | Continente |
| --- | --- | --- | --- |
| 🇲🇽 | México | `es-MX`, región `MX` | América del Norte |
| 🇺🇸 | Estados Unidos | `en-US`, región `US` | América del Norte |
| 🇩🇪 | Alemania | `de-DE`, región `DE` | Europa |
| 🇧🇷 | Brasil | `pt-BR`, región `BR` | América del Sur |
| 🇯🇵 | Japón | `ja-JP`, región `JP` | Asia |
| 🇿🇦 | Sudáfrica | `en-ZA`, región `ZA` | África |
| 🇦🇺 | Australia | `en-AU`, región `AU` | Oceanía |
| 🇨🇳 | China | `zh-CN`, región `CN` | Asia |
| 🇸🇦 | Arabia Saudita | `ar-SA`, región `SA` | Asia |

México es la selección inicial. Cambiar país reinicia las listas y la paginación, y actualiza títulos, sinopsis, géneros del detalle, textos de la interfaz, controles de Flutter y clasificaciones. Una respuesta pendiente del país anterior no se agrega al catálogo nuevo. La región se conserva al cerrar la app. En árabe se mantiene la distribución de izquierda a derecha.

`language` solicita las traducciones disponibles; `region` selecciona el mercado de consulta y sus estrenos. El carrusel y la primera sección, «Películas del país», consultan `/discover/movie` con `with_origin_country` para recomendar películas originarias del país seleccionado, ordenadas por popularidad. Las demás secciones mantienen sus consultas de cartelera, estrenos y popularidad regional. Una coproducción puede aparecer en varios países. Si falta la sinopsis traducida, la app consulta en inglés. En modo Series usa las rutas de TV de TMDB.

## Estrellas y clasificación

El carrusel muestra título y sinopsis. Las tarjetas de listas y la ficha muestran la puntuación. La clasificación regional aparece debajo de la fecha de estreno y junto a las estrellas en la ficha.

- Las estrellas convierten la puntuación **global de TMDB** de 0–10 a 0–5; no representan votos separados por país. Mantén pulsado o pasa el cursor por la puntuación para consultar la nota original y el número de votos.
- Las clasificaciones se obtienen de `/movie/{id}/release_dates`, exclusivamente del código de país seleccionado. Se prioriza el estreno en cines, después el limitado y las demás modalidades.
- Las series consultan `/tv/{id}/content_ratings`. Cuando falta el dato del país seleccionado, aparece **NR**. Si falla la consulta, se muestra «No disponible» y se puede tocar para reintentar.
- Los indicadores de clasificación de la ficha comparten la misma consulta.

Referencias oficiales: [idiomas de TMDB](https://developer.themoviedb.org/docs/languages), [películas por país de origen](https://developer.themoviedb.org/reference/discover-movie), [estrenos por región](https://developer.themoviedb.org/reference/movie-now-playing-list) y [clasificaciones por película y país](https://developer.themoviedb.org/reference/movie-release-dates).

## Arquitectura

```mermaid
flowchart LR
    UI["Pantallas Flutter y rutas GoRouter"] --> RP["Proveedores Riverpod"]
    RP --> CAT["Repositorios de catálogo y reparto"]
    CAT --> TMDB["TMDB · películas y series"]
    RP --> FAV["Drift · favoritos por tipo de contenido"]
    RP --> PREF["SharedPreferences · idioma y contenido"]
    UI --> PLAYER["Reproductor de YouTube"]
```

## APK para entrega

Desde la carpeta de Cinemapedia, ejecuta `flutter build apk --release`. El archivo sale en `build/app/outputs/flutter-apk/app-release.apk`. El archivo distribuido debe usar una configuración de TMDB autorizada para la demo.

## Verificación

```sh
flutter analyze
flutter test
```

Las pruebas usan repositorios y respuestas de API simulados; no necesitan tu clave ni acceso a TMDB. Cubren idiomas y regiones, clasificaciones locales, cambio de cachés, catálogos pequeños o vacíos, errores, paginación, navegación, gestos y pantallas pequeñas con texto ampliado.

## Notificaciones (secciones 21–24)

En iOS y Android, abre **Menú → Notificaciones → Probar notificación local**.
Acepta el permiso del sistema. El aviso aparece en el historial de la sesión.
Al tocar un aviso con el dato `movieId` se abre la película.

Para habilitar push, registra el identificador de tu app en tu proyecto Firebase
y agrega a `.env` los valores de la plataforma que vas a ejecutar:
`FCM_PROJECT_ID`, `FCM_APP_ID`, `FCM_API_KEY` y `FCM_SENDER_ID`.
En iOS, el destino físico debe estar firmado por tu equipo y Firebase debe
tener configurada la clave de APNs. Consulta la
[configuración oficial](https://firebase.google.com/docs/cloud-messaging/flutter/get-started).
El botón de prueba local funciona en Simulator sin usar FCM.

Para enviar desde una máquina autorizada, configura las credenciales de
aplicación de Google Cloud con permisos de envío a tu proyecto. En el menú de
notificaciones, copia el identificador de prueba y cárgalo en la variable
`CINEMA_FCM_DEVICE_TOKEN` del proceso que ejecuta el script:

```sh
python3 tool/send_movie_notice.py MI_PROYECTO 550 'Nueva recomendación' 'Abre la película' --dry-run
```

Quita `--dry-run` para enviar el aviso. Usa `--image https://ejemplo.com/poster.jpg` para adjuntar una imagen a los avisos remotos compatibles. En iOS firma también el destino `NotificationService` con tu equipo. Las credenciales de envío se mantienen
fuera de Flutter y del repositorio.

## Cuenta y servidor local

**Secciones 19–20 y 25–26**

El menú **Mi cuenta** permite registrarte con el formulario Cubit/Formz,
iniciar sesión con JWT y cerrar sesión. El catálogo sigue disponible
durante toda la sesión. La sesión de cuenta se conserva en memoria.

Para levantar NestJS y PostgreSQL, copia `backend/.env.example` a
`backend/.env`, asigna una contraseña de base de datos y un secreto JWT
aleatorios (por ejemplo, con `openssl rand -hex 32` para cada uno).
Desde `backend/` ejecuta `docker compose up --build`.
Desde el simulador iOS se usa `http://127.0.0.1:3000` por defecto.
Puedes cambiar la URL con `CINEMA_API_URL` en el `.env` de Flutter.
Para Web, sirve frontend y API con un mismo origen o configura un
proxy del mismo origen para acceder al servidor.

Rutas de la API:

- `POST /auth/register` con `name`, `email` y `password`.
- `POST /auth/login` con `email` y `password`.
- `GET /auth/me` con `Authorization: Bearer <JWT>`.
