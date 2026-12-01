# Cierre de Cinemapedia

La revisión partió de `main` en `3a1fc8d`. Se conservaron las capas de dominio, infraestructura y presentación, Riverpod, Dio y Drift. Se compararon los objetivos de las ramas de cierre del curso con las rutas y componentes de esta aplicación. Las mejoras usan las dependencias existentes.

| Sección | Resultado |
| --- | --- |
| 12 | La base ya incluía entidades, mapeo de TMDB, repositorio y proveedores. |
| 13 | El catálogo ya cargaba las listas, el carrusel y la paginación. |
| 14 | La navegación al detalle, la sinopsis, los géneros y el reparto ya estaban integrados. |
| 15 | La búsqueda ya abría películas y conservaba resultados. Se agruparon las pulsaciones rápidas para consultar solo el texto final. |
| 16 A/B | La app ya contaba con GoRouter, navegación inferior, vistas persistentes, icono y pantalla de arranque propios. |
| 17 | Los favoritos se guardan con Drift, la variante de almacenamiento elegida en esta práctica. Se verificaron alta, baja, recuperación y paginación. |
| 18 | Categorías muestra populares con paginación y reintento. El detalle incorpora recomendaciones navegables, fecha localizada con año y videos adicionales de YouTube. Se conserva el tráiler preferente y su alternativa en inglés. El tema sigue la apariencia del sistema. |

## Historial local

| Rama | Commit | Cambio |
| --- | --- | --- |
| practica06-seccion-15 | `27e6dfc` | Agrupación de consultas de búsqueda |
| practica06-seccion-15 | `5763e8f` | Prueba con búsquedas consecutivas, incluida la repetición del texto inicial |
| practica06-seccion-18 | `12033c5` | Cuadrícula de populares en Categorías |
| practica06-seccion-18 | `3551c6d` | Películas similares y fecha de estreno |
| practica06-seccion-18 | `3b46500` | Videos adicionales, con el mismo reproductor del tráiler |
| practica06-seccion-18 | `acd3d59` | Merge de la sección 15 con historial explícito |
| practica06-seccion-18 | `6935d4a` | Apariencia del sistema y fecha con año |
| practica06-seccion-18 | `a3c4379` | Pruebas de navegación desde Categorías y de clips sin tráiler |

## Validación

- Base inicial: dependencias resueltas desde caché, análisis limpio y 22 pruebas correctas.
- Sección 15: análisis limpio, 23 pruebas correctas y compilación debug para el simulador iOS.
- Sección 18: archivos Dart modificados formateados, análisis limpio, 25 pruebas correctas y diff sin errores de espacios.
- Las pruebas de regresión cubren las banderas, las recomendaciones por país, el menú, las flechas y el doble toque, así como la posición del inicio al volver de Favoritos. Las pruebas de red usan respuestas controladas para poder repetir los escenarios.
- Se corrigió una observación del analizador sobre las llaves en la selección de idioma. La prueba de clips verifica que un video adicional siga accesible cuando falta el tráiler.
- Se respetaron las pantallas de cuenta y notificaciones, las configuraciones existentes y los cambios locales ajenos en la raíz.
- La compilación final de Xcode para iOS 26.5 arrancó en el iPhone 17 Pro Max simulado. La pantalla inicial mostró la bandera de México, el carrusel y carteles del catálogo real. La reproducción externa de YouTube depende de la red y de la disponibilidad de cada video; se verificó el acceso al reproductor mediante pruebas de widgets.
