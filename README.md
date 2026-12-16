# Rick & Morty Explorer — Flutter App

Aplicación móvil multiplataforma desarrollada en **Flutter** que consume de forma asíncrona la API pública **Rick and Morty API** para explorar personajes, consultar sus fichas detalladas, filtrar resultados mediante un formulario validado y gestionar preferencias locales con persistencia (favoritos y tema claro/oscuro).

---

## Datos del Autor y Asignatura

* **Estudiante:** Jesús Daniel Castro Sánchez
* **Usuario de GitHub:** [@Jezzoner](https://github.com/Jezzoner)
* **Asignatura:** Programación para Dispositivos Móviles (Programación IV)
* **Docente:** Ing. Gregorio Cruz
* **Institución:** Universidad Ecotec Online
* **Colaboradores invitados:** `cegarcia-arch` y `jaguirre-svg` (invitaciones enviadas; pendientes de aceptación — ver sección *Colaboración*)

---

## Capturas de Pantalla

| Pantalla Principal (Modo Claro) | Detalle de Personaje y Favorito | Búsqueda Validada |
| :---: | :---: | :---: |
| ![Inicio](screenshots/01_home.png) | ![Detalle](screenshots/02_detail-1.png) | ![Búsqueda](screenshots/03_search_validation.png) |

| Modo Oscuro Persistente | Manejo de Errores y Reintento | Invitaciones de Colaboración |
| :---: | :---: | :---: |
| ![Modo Oscuro](screenshots/04_dark_mode-1.png) | ![Error](screenshots/05_error_state.png) | ![Colaboradores](screenshots/06_collaborators.png) |

---

## Funcionalidades Implementadas (R1 – R8)

1. **Navegación entre 3 pantallas (`R1`):** Rutas nombradas con `Navigator.pushNamed` (`HomeScreen`, `DetailScreen` y `SearchSettingsScreen`) con paso de objetos `Character` mediante argumentos de ruta.
2. **Consumo asíncrono de API REST (`R2`):** Peticiones HTTP (`GET`) con el paquete `http`, `async`/`await`, `Future`, control de *timeout* y manejo de excepciones HTTP.
3. **Modelos de datos con Null Safety (`R3`):** Clase `Character` en `lib/models/character.dart` con métodos `fromJson` y `toJson` y valores por defecto seguros ante campos nulos.
4. **Listas dinámicas y Pull-to-Refresh (`R4`):** `ListView.builder` envuelto en `RefreshIndicator` con tarjetas personalizadas reutilizables (`CharacterCard`).
5. **Estados de carga y error (`R5`):** Indicador visual `CircularProgressIndicator` durante la consulta y componente `ErrorRetryWidget` con botón de reintento ante fallos de red.
6. **Persistencia local (`R6`):** Almacenamiento local con `shared_preferences` tanto de los IDs de personajes favoritos como de la preferencia de tema visual.
7. **Formulario con validación (`R7`):** `Form` con `TextFormField` y `DropdownButtonFormField` aplicando dos reglas de validación (campo obligatorio no vacío y longitud mínima de 2 caracteres) para filtrar personajes por nombre y estado.
8. **Arquitectura modular (`R8`):** Código separado en `models/`, `services/`, `providers/`, `screens/`, `widgets/` y `theme/`, manteniendo cada archivo de pantalla por debajo de las 250 líneas y `flutter analyze` sin advertencias.

---

## Tecnologías y Paquetes Utilizados

* **Flutter SDK & Dart** (Sound Null Safety)
* [`http`](https://pub.dev/packages/http): Cliente HTTP para el consumo de la API REST.
* [`provider`](https://pub.dev/packages/provider): Gestión de estado reactiva mediante `ChangeNotifier` y `MultiProvider`.
* [`shared_preferences`](https://pub.dev/packages/shared_preferences): Persistencia clave-valor en el almacenamiento local del dispositivo.
* **API Pública:** [The Rick and Morty API](https://rickandmortyapi.com/api/character) (gratuita, sin clave de acceso).

---

## Instrucciones para Clonar y Ejecutar el Proyecto

1. **Clonar el repositorio:**
   ```bash
   git clone [https://github.com/Jezzoner/rick-morty-flutter.git](https://github.com/Jezzoner/rick-morty-flutter.git)
   cd rick-morty-flutter