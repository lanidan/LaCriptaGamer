# 🎮 La Cripta Gamer

<p align="center">
  <img src="assets/screenshots/biblioteca_screen.png" alt="La Cripta Gamer - Biblioteca Principal" width="85%" style="border-radius: 10px; box-shadow: 0 4px 20px rgba(0,0,0,0.5);" />
</p>

<p align="center">
  <strong>Gestor de biblioteca personal de videojuegos con integraciones Steam y RAWG</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Plataformas-Windows%20%7C%20Web-purple" alt="Plataformas" />
  <img src="https://img.shields.io/badge/UI%2FUX-Dark%20Gamer-7B2FBE" alt="Dark Gamer UI" />
  <img src="https://img.shields.io/badge/IESMB-Examen%20Final-success" alt="IESMB Final" />
  <img src="https://img.shields.io/badge/Licencia-Educativa%20IESMB-lightgrey" alt="Licencia" />
</p>

---

## 📌 Tabla de Contenidos

1. [Descripción del Proyecto](#-descripción-del-proyecto)
2. [Problemática y Propuesta de Valor](#-problemática-y-propuesta-de-valor)
3. [Características Principales](#-características-principales)
4. [Galería de Pantallas](#-galería-de-pantallas)
5. [Arquitectura de Software](#-arquitectura-de-software)
6. [Stack Tecnológico](#-stack-tecnológico)
7. [Guía de Instalación y Ejecución](#-guía-de-instalación-y-ejecución)
8. [Integraciones Externas](#-integraciones-externas)
9. [Estructura del Repositorio](#-estructura-del-repositorio)
10. [Información Institucional y Autores](#-información-institucional-y-autores)

---

## 📖 Descripción del Proyecto

**La Cripta Gamer** es una aplicación desarrollada con **Flutter y Dart** para reunir en una interfaz los videojuegos de una biblioteca personal. Incluye una colección inicial de ejemplo, importación de juegos instalados desde Steam, consulta de la biblioteca de Steam mediante su Web API y exploración del catálogo externo RAWG.

La aplicación también incorpora detección de procesos de videojuegos en Windows. La interfaz utiliza un diseño adaptable a distintos anchos de pantalla; el proyecto está orientado principalmente a ejecución en **Windows y Web**. Algunas funciones dependen del sistema operativo y no están disponibles en todas las plataformas.

---

## 🎯 Problemática y Propuesta de Valor

* **La Problemática:** Los jugadores de PC y consolas enfrentan el fenómeno del *"backlog fragmentado"*. Con juegos repartidos entre múltiples lanzadores cerrados, es frecuente perder tiempo buscando en qué tienda se encuentra un juego, comprar títulos por duplicado de manera accidental o tener dificultades para decidir a qué jugar con amigos en sesiones multijugador.
* **La Propuesta de Valor:** Una experiencia de usuario *"Dark Gamer"* que permite organizar el progreso personal (*Jugando*, *Pendiente*, *Completado*), buscar dentro de la biblioteca y consultar periódicamente si se detecta un juego en ejecución.

---

## ✨ Características Principales

* 🎮 **Biblioteca personal:** Colección inicial de ejemplo y tarjetas que muestran portadas, tienda, puntuación de Metacritic (cuando está disponible) y estado de progreso.
* 🟢 **Detección de juegos en ejecución:** En Windows se consultan procesos mediante PowerShell y se comparan con juegos instalados o nombres conocidos. La detección es aproximada y depende de las coincidencias disponibles.
  * **Lectura local de Steam:** Reconocimiento de juegos instalados mediante archivos `appmanifest_*.acf` de `steamapps`.
  * **Monitor auxiliar para Web:** El navegador consulta el servidor local `monitor_pc.py`, que debe iniciarse en la misma computadora.
* 🌍 **Explorador del Catálogo Mundial (RAWG API):**
  * Pestaña dedicada para buscar títulos en el catálogo de RAWG.
  * Posibilidad de añadir cualquier juego descubierto a la biblioteca personal con un solo clic.
* ⚡ **Búsqueda Predictiva y Filtrado Multidimensional:**
  * Búsqueda en tiempo real insensible a mayúsculas/minúsculas al escribir.
  * Chips superiores para filtrar por las etiquetas de tienda disponibles en el modelo (*Steam, Epic, Xbox, PS, Nintendo, Ubisoft*); no implica integración directa con todas esas tiendas.
  * Panel lateral desplegable (*Drawer* animado con `SlideTransition`) para segmentar por modalidad (*1 jugador, Coop, Multijugador*) y estado de juego.
* 🎨 **Diseño UI/UX:**
  * Paleta de colores temáticos con fondo oscuro `#1A1A2E` y acento púrpura `#7B2FBE`.
  * Diseño adaptable: el encabezado y las tarjetas reorganizan su contenido en pantallas estrechas.
  * Campos etiquetados y controles con descripciones; se toma WCAG como referencia de accesibilidad, sin afirmar una certificación formal.
  * Microinteracciones con animación de elevación cromática (*hover* de 150ms).
* ⚙️ **Centro de sincronización y demostración:** Importación local, conexión opcional con Steam Web API y simulación de actividad en vivo para mostrar el banner durante una presentación.

---

## 🖼 Galería de Pantallas

<table align="center" width="100%">
  <tr>
    <td align="center" width="33%">
      <img src="assets/screenshots/login_screen.png" alt="Pantalla de Login" width="100%" style="border-radius: 8px;" />
      <br /><strong>Figura 1:</strong> <em>Inicio de Sesión con Validación</em>
    </td>
    <td align="center" width="33%">
      <img src="assets/screenshots/biblioteca_screen.png" alt="Biblioteca Principal" width="100%" style="border-radius: 8px;" />
      <br /><strong>Figura 2:</strong> <em>Biblioteca y Banner "En Vivo"</em>
    </td>
    <td align="center" width="33%">
      <img src="assets/screenshots/filtros_drawer.png" alt="Panel de Filtros" width="100%" style="border-radius: 8px;" />
      <br /><strong>Figura 3:</strong> <em>Drawer Lateral de Filtros Avanzados</em>
    </td>
  </tr>
</table>

---

## 🏗 Arquitectura de Software

El proyecto utiliza una **arquitectura por capas sencilla**, con responsabilidades separadas. No implementa MVC estricto: las pantallas cumplen la función de presentación, `GameAggregator` coordina el estado y los servicios encapsulan las integraciones externas y locales.

```
lib/
├── data/
│   └── game_data.dart              # Modelo inmutable 'Juego', serializadores JSON y datos iniciales
├── services/
│   ├── rawg_service.dart           # Cliente REST para la API de RAWG Video Games Database
│   ├── steam_service.dart          # Integración con Valve Steam Web API y túnel CORS
│   ├── local_process_service.dart  # Lector de appmanifest locales y escáner de procesos Windows
│   └── game_aggregator.dart        # Orquestador central (ChangeNotifier Singleton + Timer en 2.º plano)
├── screens/
│   ├── login_screen.dart           # Vista de inicio de sesión con validación de credenciales
│   └── biblioteca_screen.dart      # Vista principal, tabs de catálogo, buscador, chips y modal de ajustes
├── widgets/
│   └── game_card.dart              # Componente de tarjeta con carátula HD, badges y feedback hover
├── theme.dart                      # Definición de tokens de color (AppColors) y estilos tipográficos
└── main.dart                       # Punto de entrada de la aplicación Flutter (MaterialApp)
```

### Principios de Ingeniería Aplicados
1. **Inmutabilidad en el Dominio:** La clase `Juego` está marcada con `@immutable` y dispone de constructor `const`. Los cambios se representan creando copias mediante `copyWith`, reduciendo modificaciones accidentales.
2. **Gestión de Estado Reactiva:** Implementada mediante `ChangeNotifier` en `GameAggregator`. Cuando cambia la biblioteca o la detección de actividad, el agregador notifica a la pantalla para actualizar la información visible.
3. **Manejo de errores:** las consultas a servicios externos tienen límites de espera y contemplan errores de conexión. La biblioteca inicial permite recorrer la interfaz sin conectarse a servicios externos.

---

## 💻 Stack Tecnológico

| Herramienta / Tecnología | Versión | Rol en el Proyecto |
| :--- | :---: | :--- |
| **Flutter SDK** | 3.x | Framework multiplataforma; la demostración está orientada a Web y Windows Desktop. |
| **Dart** | 3.x | Lenguaje de programación fuertemente tipado con *Sound Null Safety*. |
| **Material Design 3** | Latest | Base de componentes adaptada a la temática personalizada *Dark Gamer*. |
| **Package `http`** | 1.6.0 | Consumo asíncrono de APIs REST (RAWG y Steam Web API). |
| **Python** | 3.x | Servidor auxiliar ultraligero (`monitor_pc.py`) para el túnel de procesos locales en Web. |
| **Git & GitHub** | Latest | Control de versiones y alojamiento del repositorio público oficial. |

---

## 🚀 Guía de Instalación y Ejecución

### Prerrequisitos
* [Flutter SDK](https://docs.flutter.dev/get-started/install/windows) (versión 3.19 o superior configurada en el `PATH`).
* [Git](https://git-scm.com/) instalado.
* Python 3.x (opcional, utilizado para el monitor de procesos locales cuando se corre en navegador Web).

### 1. Clonar el repositorio
```bash
git clone https://github.com/Lanternest/LaCriptaGamer.git
cd LaCriptaGamer/la_cripta_gamer
```

### 2. Descargar las dependencias
```bash
flutter pub get
```

### 3. Ejecución

#### Opción A: En Microsoft Edge / Chrome (Recomendada y rápida)
Puedes iniciar la app con el lanzador de 1 clic:
* **Hacer doble clic en:** `iniciar_cripta.bat`
* O desde la terminal:
```powershell
python monitor_pc.py
flutter run -d edge
```

#### Opción B: Como aplicación nativa de escritorio de Windows (.exe)
*(Requiere tener instalado Visual Studio 2022 con la carga de trabajo "Desarrollo para el escritorio con C++")*
```powershell
flutter run -d windows
```

### 🔑 Credenciales de Demostración para el Login
* **Correo:** `gamer@cripta.com`
* **Contraseña:** `1234`

---

## 🔌 Integraciones Externas

### 1. Importación Local de Steam (Sin necesidad de claves)
Al presionar el botón de ajustes (icono ⇄ en la barra superior), se encuentra disponible el botón:
* **"📥 Importar Juegos Instalados"**: Lee directamente los manifiestos de instalación de Steam en el disco local (`C:\Program Files (x86)\Steam\steamapps`) e importa automáticamente los títulos con sus portadas oficiales en milisegundos.

### 2. Valve Steam Web API
* Permite sincronizar la colección completa en la nube e inspeccionar el estado en vivo a través del campo `gameextrainfo`.
* **Cómo obtener la API Key gratuita:**
  1. Ingresar en [steamcommunity.com/dev/apikey](https://steamcommunity.com/dev/apikey).
  2. Escribir `localhost` en el nombre de dominio y presionar *Register*.
  3. Copiar la clave alfanumérica y pegarla en la configuración de la app junto con el SteamID64.
  *Nota:* El perfil de Steam debe tener configurada la opción *"Detalles de los juegos"* en **Público** en las opciones de privacidad de Steam.

### 3. RAWG Video Games Database
* Conectado mediante clave REST para consultar carátulas en alta definición, géneros oficiales, fechas de lanzamiento y puntajes de Metacritic.

---

## 📱 Diseño adaptable y alcance multiplataforma

La interfaz reorganiza el encabezado en pantallas estrechas, limita el ancho del formulario de acceso y permite que las etiquetas de las tarjetas se distribuyan en varias líneas. Estas decisiones aplican un enfoque mobile first y diseño responsive. La ejecución y las funciones específicas deben verificarse en cada plataforma: la inspección de procesos y el acceso a los manifiestos de Steam son funciones dependientes de Windows; en Web requieren el monitor local Python.

## ⚠️ Alcance y limitaciones conocidas

- El inicio de sesión es una validación local de demostración, no una autenticación segura.
- No hay registro de usuarios ni persistencia de la biblioteca: los cambios se conservan durante la sesión actual.
- RAWG y Steam dependen de conectividad, disponibilidad de sus servicios y credenciales válidas cuando corresponda.
- Los botones de autenticación social no forman parte de las funciones implementadas.
- La detección de procesos es específica de Windows; la versión Web necesita ejecutar `monitor_pc.py` localmente.
- Las plataformas que Flutter permite compilar no implican que todas las funciones del proyecto estén implementadas o verificadas en cada una.

## 🏛 Información Institucional y Autores

* **Institución:** Instituto de Educación Superior Manuel Belgrano (IESMB)
* **Carrera:** Tecnicatura Superior en Desarrollo de Software (3.º Año)
* **Espacio Curricular:** Arquitectura y Diseño de Interfaces
* **Instancia:** Examen Final / 2.º Examen Parcial · Ciclo Lectivo 2025 / 2026

### Desarrolladores
* **Gustavo Emanuel Lautaro Salvi**
* **Leandro Damián Chiarello**

---

<p align="center">
  <em>Desarrollado con dedicación para el Examen Final de Arquitectura y Diseño de Interfaces · IESMB 2025/2026</em>
</p>
