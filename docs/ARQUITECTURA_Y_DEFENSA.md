# La Cripta Gamer — Arquitectura y guía breve de defensa

## Objetivo

Centralizar en una interfaz la biblioteca personal de videojuegos, combinar una colección inicial con datos obtenidos de Steam y RAWG, y mostrar actividad de juego detectada localmente cuando la plataforma lo permite.

## Arquitectura

El proyecto utiliza una arquitectura por capas sencilla (no MVC estricto):

- **Presentación:** `screens/` contiene `LoginScreen` y `BibliotecaScreen`; `widgets/` contiene componentes reutilizables como `GameCard`.
- **Modelo:** `data/game_data.dart` define la entidad inmutable `Juego` y los datos iniciales.
- **Coordinación y estado:** `services/game_aggregator.dart` centraliza la biblioteca, coordina servicios y notifica cambios mediante `ChangeNotifier`. La instancia se comparte mediante Singleton.
- **Integraciones:** `SteamService` consulta Steam Web API; `RawgService` consulta RAWG; `LocalProcessService` lee manifiestos y procesos de Windows o consulta el monitor local en Web.

## Flujo de datos

1. `main.dart` inicia `CriptaGamerApp` y muestra `LoginScreen`.
2. El login de demostración valida credenciales locales y navega a `BibliotecaScreen`.
3. La pantalla escucha a `GameAggregator`.
4. El agregador consulta los servicios correspondientes y transforma los resultados al modelo común `Juego`.
5. Cuando cambia la biblioteca o la actividad detectada, `notifyListeners()` informa a la pantalla para reconstruir la vista.

## Decisiones de interfaz

- La interfaz adapta el encabezado y el formulario a pantallas estrechas.
- Las tarjetas permiten que sus etiquetas ocupen más de una línea.
- Se mantiene una paleta oscura con acento violeta para dar consistencia visual.
- Los controles importantes incluyen etiquetas o tooltips; los campos de acceso tienen etiquetas visibles.

## Alcance y limitaciones

- El acceso es demostrativo y no es autenticación real.
- No existe base de datos ni persistencia: la biblioteca se mantiene en memoria durante la ejecución.
- Steam requiere SteamID64, API Key y que los datos del perfil permitan la consulta.
- RAWG requiere conectividad y una clave válida.
- La inspección de procesos y archivos instalados es específica de Windows.
- En Web, la detección local depende de ejecutar `monitor_pc.py` en la misma PC.
- La simulación de actividad es una ayuda de demostración, no una detección real.

## Guion breve para explicar la arquitectura

> Elegí una arquitectura por capas porque el tamaño y el alcance del proyecto no justifican una arquitectura distribuida. Las pantallas se ocupan de presentar la información, el modelo `Juego` unifica los datos y los servicios encapsulan las fuentes externas o locales. `GameAggregator` coordina esas piezas y usa `ChangeNotifier` para avisar a la interfaz cuando cambia el estado. Esto reduce el acoplamiento y facilita mantener o reemplazar una integración sin reescribir las pantallas.
