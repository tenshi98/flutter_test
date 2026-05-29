# Flutter Showcase App 🚀

Una aplicación de demostración de Flutter desarrollada con **Clean Architecture** (Arquitectura Limpia), inyección de dependencias modular, persistencia de datos local y remota, autenticación JWT segura y un showcase interactivo de componentes de interfaz de usuario de Material 3 con estilos.

---

## 📋 Tabla de Contenidos

1. [Tecnologías Utilizadas](#-tecnologías-utilizadas)
2. [Características](#-características)
3. [Requisitos](#-requisitos)
4. [Instalación](#-instalación)
5. [Configuración](#-configuración)
6. [Cómo Ejecutar el Proyecto](#-cómo-ejecutar-el-proyecto)
7. [Estructura de Carpetas Completa](#-estructura-de-carpetas-completa)
8. [Explicación de Módulos y Archivos](#-explicación-de-módulos-y-archivos)
9. [Solución de Problemas (Troubleshooting)](#-solución-de-problemas-troubleshooting)
10. [Notas Adicionales](#-notas-adicionales)

---

## 🛠️ Tecnologías Utilizadas

El proyecto utiliza una combinación de tecnologías robustas y modernas recomendadas por la comunidad de Flutter:

*   **Entorno Core**: [Flutter SDK](https://flutter.dev) (>= 3.0.0 < 4.0.0) y [Dart](https://dart.dev).
*   **Gestión de Estado**: [Provider](https://pub.dev/packages/provider) para una gestión reactiva, predecible y eficiente del flujo de datos en la interfaz.
*   **Enrutamiento**: [GoRouter](https://pub.dev/packages/go_router) para una navegación declarativa basada en URLs, con soporte nativo de guards para redirección por autenticación y subrutas (ShellRoute).
*   **Cliente HTTP**: [Dio](https://pub.dev/packages/dio) para la comunicación con APIs REST, configurado con interceptores personalizados para manejo de errores globales, logging y adjuntado dinámico de headers de autorización Bearer.
*   **Base de Datos Local**: [Hive](https://pub.dev/packages/hive) y [Hive Flutter](https://pub.dev/packages/hive_flutter) como base de datos NoSQL ultrarrápida de clave-valor para la persistencia local de notas de texto.
*   **Almacenamiento Seguro**: [Flutter Secure Storage](https://pub.dev/packages/flutter_secure_storage) para la persistencia encriptada del token JWT y correo electrónico en dispositivos físicos/emuladores.
*   **Utilidades y Formatos**: [Intl](https://pub.dev/packages/intl) para localización/formateo de fechas y [Logger](https://pub.dev/packages/logger) para depuración avanzada por consola.

---

## ✨ Características

*   **Arquitectura Limpia (Clean Architecture)**: Separación estricta de responsabilidades en tres capas fundamentales (**Data**, **Domain** y **Presentation**), lo que facilita las pruebas unitarias, la mantenibilidad y la escalabilidad del sistema.
*   **Autenticación Persistente**: Flujo completo de inicio y cierre de sesión conectado a la API de demostración de `dummyjson.com/auth`. Credenciales encriptadas localmente y verificación automática de estado de sesión al iniciar la aplicación.
*   **CRUD Remoto (API REST)**: Operaciones asíncronas de lectura, creación, actualización y eliminación de recursos consumidos en tiempo real desde la API de pruebas `jsonplaceholder.typicode.com` con control de estados de carga, error y éxito.
*   **Persistencia y CRUD Local**: Creación, edición y borrado de notas guardadas localmente mediante cajas binarias encriptadas u optimizadas de Hive, con generación automática de adaptadores binarios (`TypeAdapter`).
*   **Showcase de Componentes UI**: Catálogo visual interactivo que exhibe los elementos del sistema de diseño (campos de texto temáticos, selectores avanzados de fecha y hora en formato de 12 y 24 horas, dropdowns inteligentes con motor de búsqueda en tiempo real modal, botones en sus distintas variantes, sliders e interruptores reactivos).
*   **Diseño Multi-Tema**: Soporte dinámico para Tema Claro y Tema Oscuro que responde al sistema del dispositivo, configurado minuciosamente a través de una paleta centralizada en `ui_config.dart`.

---

## 📌 Requisitos

Antes de iniciar la instalación, asegúrate de contar con los siguientes elementos configurados en tu sistema local:

*   **Flutter SDK**: Versión `3.0.0` o superior instalada de forma global.
*   **Dart SDK**: Versión compatible (incluida en el Flutter SDK).
*   **Entorno de ejecución**:
    *   **Android**: Android Studio con SDK instalado y un Emulador Android (o dispositivo físico con depuración USB activa).
    *   **iOS** (solo macOS): Xcode configurado para desarrollo iOS.
    *   **Escritorio/Web**: Navegador Google Chrome para ejecución web, o compiladores C++ nativos configurados en tu sistema operativo si ejecutas en Linux/Windows.

---

## ⚙️ Instalación

Sigue estos pasos en la terminal para clonar el repositorio y descargar las dependencias requeridas:

1.  **Clonar el repositorio**:
    ```bash
    git clone https://github.com/tenshi98/flutter_test
    cd flutter_test
    ```

2.  **Obtener dependencias de Flutter**:
    ```bash
    flutter pub get
    ```

3.  **Generar adaptadores Hive localmente**:
    El proyecto utiliza código generado para que Hive pueda leer y guardar objetos personalizados (`NoteModel`). Ejecuta el siguiente comando para generar los archivos de persistencia local:
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```

---

## 🛠️ Configuración

### 🎨 Diseño y Colores (`lib/ui_config.dart`)
La personalización de la interfaz se controla de manera única en [ui_config.dart]. Modificando este archivo, puedes cambiar de manera instantánea el comportamiento visual (colores de botones, inputs, barras, badges e interfaces ODS) de todos los widgets del sistema:

*   `background`: Fondo base de las pantallas en modo claro.
*   `textPrimary`, `textSecondary`, `textSuccess`, etc.: Paleta para colores semánticos de textos y badges.
*   `btnPrimary`, `btnSecondary`, `btnSuccess`: Colores asignados a los botones.
*   `inputDecorationFill` e `inputDecorationBorder`: Aspecto visual de los campos de formulario.

### 🌐 Endpoints y APIs (`lib/core/network/dio_client.dart`)
El cliente HTTP [dio_client.dart] contiene dos configuraciones principales:

1.  **API Remota General**: Consume datos de `https://jsonplaceholder.typicode.com` para el CRUD de ítems remotos.
2.  **API de Autenticación**: Consume servicios de `https://dummyjson.com/auth` para validar credenciales y obtener tokens JWT de prueba.

---

## 🚀 Cómo Ejecutar el Proyecto

Puedes compilar y arrancar la aplicación en tu plataforma favorita utilizando los comandos oficiales de la CLI de Flutter:

*   **Detectar dispositivos disponibles**:
    ```bash
    flutter devices
    ```

*   **Ejecutar en modo Debug (Dispositivo por defecto)**:
    ```bash
    flutter run
    ```

*   **Ejecutar específicamente en Google Chrome (Web)**:
    ```bash
    flutter run -d chrome
    ```

*   **Ejecutar en un dispositivo móvil específico (ej. Android Emulator)**:
    ```bash
    flutter run -d <ID_DEL_DISPOSITIVO>
    ```

*   **Compilar archivos listos para producción**:
    *   **Android (APK)**: `flutter build apk --release`
    *   **iOS**: `flutter build ipa --release`
    *   **Web**: `flutter build web --release`

---

## 📁 Estructura de Carpetas Completa

A continuación se detalla la arquitectura modular y Clean Architecture de la aplicación dentro de la carpeta `lib/`:

```text
lib/
├── core/                               # Núcleo compartido e independiente del negocio
│   ├── di/
│   │   └── app_shell.dart              # Layout y barra de navegación inferior unificada
│   ├── error/
│   │   └── failures.dart               # Modelo de fallos (Red, Servidor, Autenticación)
│   ├── network/
│   │   └── dio_client.dart             # Cliente HTTP Dio con interceptores de seguridad/logs
│   ├── router/
│   │   └── app_router.dart             # Gestión de rutas declarativas con GoRouter
│   ├── storage/
│   │   └── storage_service.dart        # Almacenamiento local encriptado y seguro
│   ├── theme/
│   │   ├── app_button_style.dart       # Estilo base para botones elevados
│   │   ├── app_outline_button_style.dart # Estilo base para botones delineados
│   │   ├── app_text_button_style.dart  # Estilo base para botones de texto plano
│   │   └── app_theme.dart              # Configuración de temas Light y Dark en Material 3
│   ├── utils/
│   │   └── logger.dart                 # Proveedor global de logs por consola
│   └── widgets/
│       ├── item_card_skeleton.dart     # Widget animado para efecto Shimmer en cargas
│       ├── item_card.dart              # Componente de tarjeta de diseño premium
│       ├── item_model.dart             # Modelo visual auxiliar para componentes gráficos
│       └── searchable_dropdown.dart    # Dropdown con campo de búsqueda y selector modal
├── features/                           # Características modulares divididas por capas
│   ├── auth/                           # MÓDULO DE AUTENTICACIÓN
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── auth_remote_data_source.dart # Petición HTTP para inicio de sesión
│   │   │   ├── models/
│   │   │   │   └── auth_model.dart              # Mapeo de sesión y token JWT
│   │   │   └── repositories/
│   │   │       └── auth_repository_impl.dart    # Orquestación de datos remotos y persistencia segura
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── auth_entity.dart             # Entidad lógica de credenciales de usuario
│   │   │   ├── repositories/
│   │   │   │   └── auth_repository.dart         # Contrato/Interfaz del repositorio
│   │   │   └── usecases/
│   │   │       └── auth_usecases.dart           # Casos de uso de autenticación
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── auth_provider.dart           # Gestión de estado de sesión (cargando/autenticado)
│   │       └── screens/
│   │           └── login_screen.dart            # Pantalla de Login con datos demo
│   ├── home/                           # MÓDULO DE INICIO (HOME)
│   │   └── presentation/
│   │       └── screens/
│   │           └── home_screen.dart             # Pantalla de bienvenida principal de la aplicación
│   ├── items/                          # MÓDULO DE ÍTEMS REMOTOS (CRUD)
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── item_remote_data_source.dart # Cliente REST para llamadas CRUD asíncronas
│   │   │   ├── models/
│   │   │   │   └── item_model.dart              # Conversión JSON a objetos de datos
│   │   │   └── repositories/
│   │   │       └── item_repository_impl.dart    # Implementación del repositorio de ítems
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── item_entity.dart             # Entidad lógica del recurso ítem
│   │   │   ├── repositories/
│   │   │   │   └── item_repository.dart         # Interfaz para aislamiento de la capa Data
│   │   │   └── usecases/
│   │   │       └── item_usecases.dart           # Casos de uso CRUD de ítems
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── item_provider.dart           # Manejador reactivo para listas y formularios remotos
│   │       └── screens/
│   │           ├── item_form_screen.dart        # Formulario para crear o editar ítems remotos
│   │           └── items_list_screen.dart       # Listado de ítems remotos con modal de búsqueda
│   ├── notes/                          # MÓDULO DE NOTAS LOCALES (HIVE)
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── note_local_data_source.dart  # Acceso directo y operaciones en la base de datos Hive
│   │   │   ├── models/
│   │   │   │   ├── note_model.dart              # Modelo extendido compatible con anotaciones Hive
│   │   │   │   └── note_model.g.dart            # Generador de adaptador autogenerado
│   │   │   └── repositories/
│   │   │       └── note_repository_impl.dart    # Lógica de datos de persistencia local
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── note_entity.dart             # Entidad pura de la nota local
│   │   │   ├── repositories/
│   │   │   │   └── note_repository.dart         # Interfaz del repositorio de notas
│   │   │   └── usecases/
│   │   │       └── note_usecases.dart           # Casos de uso CRUD locales
│   │   └── presentation/
│   │       ├── providers/
│   │       │   └── note_provider.dart           # Gestión de estado síncrono/asíncrono de notas
│   │       └── screens/
│   │           ├── note_form_screen.dart        # Formulario de creación y modificación de notas
│   │           └── notes_list_screen.dart       # Lista local de notas con diálogos de confirmación
│   ├── profile/                        # MÓDULO DE PERFIL
│   │   └── presentation/
│   │       └── screens/
│   │           └── profile_screen.dart          # Muestra datos del usuario actual y botón para logout
│   └── showcase/                       # MÓDULO SHOWCASE
│       └── presentation/
│           └── screens/
│               └── showcase_screen.dart         # Catálogo completo de componentes e inputs premium
├── main.dart                           # Inicializador de servicios globales y punto de arranque
└── ui_config.dart                      # Configuración unificada de colores y tokens de diseño
```

---

## 📖 Explicación de Módulos y Archivos

### 🟢 Módulo Core (Servicios Compartidos)
*   **`di/app_shell.dart`**: Envuelve la interfaz a través de `ShellRoute`. Posee la barra de navegación (`NavigationBar`) integrada con GoRouter que reacciona a los clics del usuario actualizando dinámicamente la ruta visual entre Inicio, Ítems, Notas y el Showcase.
*   **`network/dio_client.dart`**: Implementación robusta del cliente HTTP. Define la clase principal `DioClient` cargada con tres interceptores clave:
    1.  `_AuthInterceptor`: Recupera el token encriptado desde el almacenamiento seguro y lo inyecta automáticamente en la cabecera `Authorization` como Bearer Token.
    2.  `_LoggingInterceptor`: Registra con claridad los datos de peticiones enviadas y respuestas recibidas por consola para acelerar el desarrollo.
    3.  `_ErrorInterceptor`: Captura las fallas del servidor (ej. 401 Unauthorized, timeouts, pérdida total de conexión) y las mapea en clases de error legibles.
*   **`storage/storage_service.dart`**: Administra la persistencia mediante `flutter_secure_storage`. Habilita el guardado, lectura y borrado seguro del token del usuario y el email, forzando la opción `encryptedSharedPreferences` en dispositivos Android para cumplir con políticas modernas de privacidad.
*   **`theme/app_theme.dart`**: Transforma los tokens de color globales de `ui_config.dart` en configuraciones semánticas de Material 3 para ambos estados (Claro/Oscuro). Configura de raíz el comportamiento visual de inputs, cards, botones e indicadores de navegación.
*   **`widgets/searchable_dropdown.dart`**: Un widget dinámico genérico (`<T>`) reutilizable. Cuando el usuario interactúa con él, despliega un modal inferior (`BottomSheet`) con un buscador interactivo que filtra de manera asíncrona o estática la lista de opciones suministrada.

### 🔵 Capas de Características (Features)
El desarrollo está estructurado bajo los estándares de Clean Architecture:
*   **Domain (Capa Dominio)**: Es el núcleo lógico de la aplicación. Contiene objetos simples denominados **Entities** que describen el modelo de datos sin conocer bases de datos ni servicios web. Adicionalmente, posee interfaces de repositorios que definen qué operaciones se pueden hacer, y los **Use Cases** que ejecutan estas operaciones específicas de negocio.
*   **Data (Capa Datos)**: Implementa los contratos definidos en Domain. Se subdivide en **Models** (que añaden conversiones JSON/Hive a las entidades básicas), **Data Sources** (llamadas directas a bases de datos o servicios de red a través de Dio) y **Repositories Implementations** (que coordinan de dónde leer/escribir la información).
*   **Presentation (Capa Presentación)**: Contiene toda la interfaz visual y su interacción directa. Se compone de **Screens** (pantallas visuales completas), **Widgets** locales al módulo, y **Providers** (gestores de estado que notifican cambios a la interfaz de forma reactiva y limpia).

---

## 🔍 Solución de Problemas (Troubleshooting)

### 1. Error de compilación en adaptadores de Hive (`Missing TypeAdapter`)
*   **Problema**: Si realizas cambios en los campos o nombres dentro de `note_model.dart`, la aplicación lanzará un error indicando que no se encuentra un adaptador registrado.
*   **Solución**: Debes volver a compilar el adaptador de persistencia ejecutando en la terminal:
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```

### 2. Error en web con imágenes o recursos restringidos (CORS)
*   **Problema**: Carga de avatares, imágenes de internet o recursos HTTP bloqueados al compilar o correr en modo web (`flutter run -d chrome`).
*   **Solución**: Esto ocurre por restricciones de origen de la API remota. Para pruebas locales, puedes deshabilitar la seguridad del navegador corriendo en modo web sin restricciones web de seguridad:
    ```bash
    flutter run -d chrome --web-browser-flag "--disable-web-security"
    ```

### 3. Excepciones de Red o Errores HTTP 401 persistentes
*   **Problema**: La aplicación se queda en estado de carga o no recupera los ítems remotos mostrando un error en pantalla.
*   **Solución**:
    1.  Verifica que cuentas con una conexión activa a internet.
    2.  Si la sesión expiró en el servidor virtual, el interceptor de seguridad lanzará un error 401. Cierra sesión en la pantalla de perfil (`/profile`) para limpiar el almacenamiento local seguro y vuelve a iniciar sesión para generar un token fresco.

### 4. Problemas de lectura de claves cifradas en Android
*   **Problema**: Excepción al escribir en el almacenamiento seguro en emuladores con APIs antiguas de Android.
*   **Solución**: En `storage_service.dart`, la configuración por defecto usa `encryptedSharedPreferences: true`. Si trabajas con emuladores muy antiguos que no soportan este cifrado de manera nativa, puedes deshabilitarlo en entornos de pruebas locales modificando la instanciación de las opciones en dicho archivo.

---

## 📝 Notas Adicionales

*   **Principios SOLID**: Al separar la capa de acceso a datos de la interfaz visual mediante contratos de interfaces, el código respeta los principios de responsabilidad única e inversión de dependencias. Reemplazar la base de datos Hive por SQLite o la API externa por otra interfaz de servicios es posible modificando únicamente la capa `Data` sin impactar las pantallas visuales.
*   **Rendimiento en Hive**: Se utiliza un enfoque no relacional con claves autoincrementales binarias para garantizar tiempos de respuesta en lectura/escritura inferiores a 1ms, asegurando la fluidez del hilo principal (`main UI thread`).
*   **Gestión de Formularios Reactivos**: Las pantallas de creación y edición (`item_form_screen.dart`, `note_form_screen.dart` y `login_screen.dart`) utilizan controladores de texto nativos de Flutter vinculados a estados de carga de Providers para deshabilitar automáticamente botones y formularios durante transacciones pendientes, previniendo así envíos duplicados de datos.
