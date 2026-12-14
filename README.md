# Recetario App

Aplicación móvil en Flutter para buscar recetas en [TheMealDB](https://www.themealdb.com/api.php), consultar sus ingredientes y preparación, y guardar tus favoritas. Los favoritos se conservan en el dispositivo aunque se cierre la aplicación.

- **Autor:** Diego José del Valle Zuñiga ([diego2001z](https://github.com/diego2001z))
- **Asignatura:** Programación para Dispositivos Móviles (Programación IV) · Universidad Ecotec
- **Docente:** Gregorio Cruz

## Así se ve

| Lista | Detalle | Favoritos |
| :---: | :---: | :---: |
| <img src="screenshots/lista.png" width="220"> | <img src="screenshots/detalle.png" width="220"> | <img src="screenshots/favoritos.png" width="220"> |

Si la búsqueda no cumple las reglas, la app muestra un aviso:

<img src="screenshots/validacion.png" width="220">

Sin conexión, la app muestra el error y el botón **Reintentar**:

<img src="screenshots/error.png" width="220">

## Qué puedes hacer

- Ver una lista de recetas con foto, categoría y país de origen, y abrir el detalle de cada una.
- Buscar recetas por nombre o ingrediente (en inglés). Si el campo está vacío, tiene menos de 3 caracteres o incluye números o símbolos, la app muestra un aviso.
- Ver el indicador de carga mientras se consulta la API y volver a intentar la carga cuando falla la conexión.
- Agregar o quitar una receta de favoritos desde el detalle y consultarlas en la pantalla de favoritos. La lista sigue disponible al volver a abrir la app en el mismo dispositivo.

## Tecnologías

| Tecnología | Uso en el proyecto |
| --- | --- |
| Flutter y Dart | Interfaz, navegación y modelos de datos. |
| `http` | Consulta asíncrona de recetas a la API REST. |
| `provider` | Estado compartido de los favoritos entre pantallas (tema investigado). |
| `shared_preferences` | Almacenamiento local de los favoritos. |
| `material_ui` | Componentes de interfaz Material. |

El código está separado en `lib/models/` (datos), `lib/services/` (API y almacenamiento), `lib/providers/` (estado), `lib/screens/` (pantallas) y `lib/widgets/` (componentes reutilizables).

## Instalación y ejecución

Necesitas **Git**, **Flutter** y un navegador Chrome, un emulador Android o un teléfono con depuración USB. Puedes comprobar la instalación y los dispositivos disponibles con `flutter doctor` y `flutter devices`.

Abre una terminal y ejecuta:

```bash
git clone https://github.com/diego2001z/recetario_app.git
cd recetario_app
flutter pub get
flutter run
```

Si Flutter muestra más de un dispositivo, elige donde quieres abrir la app (por ejemplo, `flutter run -d chrome`). Se necesita Internet para buscar recetas; los favoritos ya guardados se muestran sin conexión. Para comprobar el código localmente:

```bash
flutter analyze
```

## Investigación aplicada: estado compartido con Provider

**Problema.** La pantalla de detalle marca una receta como favorita y la pantalla de favoritos debe mostrarla. Sin un estado compartido habría que pasar datos y funciones de una pantalla a otra, o reconstruirlo todo con `setState`. Provider permite que los favoritos vivan en un solo objeto que las pantallas consultan y escuchan.

**Instalación y configuración.** El paquete se agrega con `flutter pub add provider` (ya figura en `pubspec.yaml`). En `main.dart` se envuelve la app con `ChangeNotifierProvider`, por encima de `MaterialApp`, y se carga la lista guardada al iniciar. `FavoritesProvider` concentra las operaciones de consultar y agregar o quitar favoritos, y `FavoritesService` los guarda en el dispositivo con `shared_preferences`.

**Ejemplo: agregar o quitar un favorito.**

```dart
Future<void> toggle(Meal meal) async {
  if (isFavorite(meal.id)) {
    _favorites.removeWhere((m) => m.id == meal.id);
  } else {
    _favorites.add(meal);
  }
  notifyListeners();
  await _service.save(_favorites);
}
```

`isFavorite` revisa si la receta ya está guardada, `notifyListeners` avisa a las pantallas que deben redibujarse y `save` guarda la lista actualizada en el dispositivo. En las pantallas, `context.watch` reconstruye el widget cuando cambian los favoritos (por ejemplo, el texto del botón "Agregar a favoritos" o "Quitar de favoritos") y `context.read` se usa dentro de los botones, solo para ejecutar la acción.

**Dificultades técnicas.**

- Al crear `FavoritesService`, el analizador marcaba errores porque el paquete `shared_preferences` no estaba instalado. Se resolvió con `flutter pub add shared_preferences provider`.
- Las recetas se guardan como texto JSON. Al leerlas, `jsonDecode` devuelve un tipo dinámico, por lo que hay que convertirlo a `Map<String, dynamic>` y reconstruir la receta con `Meal.fromStorage`.
- La versión reciente de Flutter marcó como obsoleto el import `package:flutter/material.dart`. Se migró a `material_ui` con `dart fix` y `flutter analyze` quedó sin advertencias.
- En modo desarrollo, la cinta "DEBUG" tapaba el ícono de favoritos de la barra superior. Se ocultó con `debugShowCheckedModeBanner: false`.

**Fuentes técnicas:**

1. [provider en pub.dev](https://pub.dev/packages/provider).
2. [Gestión de estado simple, documentación de Flutter](https://docs.flutter.dev/data-and-backend/state-mgmt/simple).
3. [shared_preferences en pub.dev](https://pub.dev/packages/shared_preferences).
4. [Migrar a material_ui y cupertino_ui, documentación de Flutter](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).

## Colaboración

| Pull Request | Autor | Mejora |
| --- | --- | --- |
| #PR_1 | @COMPAÑERO_1 | MEJORA_1 |
| #PR_2 | @COMPAÑERO_2 | MEJORA_2 |

## Uso de IA

Usé Claude (Anthropic) como apoyo para el aprendizaje y para obtener una guía paso a paso del proyecto, además de ejemplos de código que luego escribí, probé y adapté en Visual Studio Code. Con su ayuda entendí la estructura de carpetas, el consumo de la API con `http`, el manejo de estado con Provider y la resolución de errores como los del analizador de Flutter. Probé la app en Chrome, corregí los errores que aparecieron al ejecutarla y puedo explicar el código que entrego. La declaración completa y firmada está en el informe PDF.

## Enlaces

- **APK:** ENLACE_AL_RELEASE
- **Video demo:** ENLACE_AL_VIDEO