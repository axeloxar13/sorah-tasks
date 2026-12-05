# SORAH Tasks – Prueba Técnica Flutter

Aplicación móvil desarrollada en Flutter como parte de la prueba técnica de Grupo Tecnológico SORAH.

El proyecto implementa una aplicación de gestión de tareas con almacenamiento local mediante SQLite, administración reactiva del estado utilizando Riverpod y procesamiento de 100,000 registros artificiales en segundo plano mediante Isolates.

---

## 1. Objetivo del proyecto

Desarrollar una aplicación móvil que permita administrar tareas de manera local, sin depender de una conexión a Internet, y demostrar el procesamiento de grandes cantidades de información sin bloquear la interfaz de usuario.

El proyecto también incluye ejercicios de lógica de programación y una consulta SQL.

## 2. Tecnologías utilizadas

| Tecnología | Uso |
|---|---|
| Flutter | Desarrollo de la aplicación móvil |
| Dart | Lenguaje de programación |
| Riverpod | Administración del estado |
| SQLite | Base de datos local |
| sqflite | Conexión y operaciones con SQLite |
| compute() | Procesamiento en segundo plano |
| Isolates | Ejecución independiente del procesamiento |
| UUID | Generación de identificadores únicos |
| path | Manejo de rutas |
| path_provider | Acceso a directorios del dispositivo |
| intl | Manejo y formato de fechas |

## 3. Arquitectura y organización

Se utilizó una arquitectura organizada por responsabilidades para separar la interfaz, la lógica de negocio, el estado y el acceso a los datos.

### Estructura del proyecto

```text
sorah_tasks/
│
├── lib/
│   │
│   ├── ejercicios/
│   │   ├── ejercicio1.dart
│   │   ├── ejercicio2.dart
│   │   ├── ejercicio3.dart
│   │   └── ejercicio4.dart
│   │
│   ├── models/
│   │   └── task.dart
│   │
│   ├── providers/
│   │   └── tasks_provider.dart
│   │
│   ├── services/
│   │   ├── database_service.dart
│   │   └── processing_service.dart
│   │
│   ├── screens/
│   │   └── tasks_screen.dart
│   │
│   ├── demo_ejercicios.dart
│   └── main.dart
│
├── sql/
│   ├── ejercicio5.sql
│   └── probar_sql.py
│
├── test/
│
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

### Responsabilidad de cada componente

**Models – Modelo de datos**

Archivo: `lib/models/task.dart`

Contiene la clase `Task`, que representa una tarea dentro de la aplicación.

Define los atributos, la conversión de objetos a mapas para SQLite, la conversión de registros de SQLite a objetos Dart y el método `copyWith()` para generar versiones modificadas de una tarea.

**Providers – Administración del estado**

Archivo: `lib/providers/tasks_provider.dart`

Se utiliza Riverpod mediante `AsyncNotifierProvider` y `AsyncNotifier<List<Task>>`.

La elección de `AsyncNotifier` permite manejar operaciones asíncronas relacionadas con SQLite y representar los estados de carga, datos y error.

El proveedor se encarga de:

- Consultar las tareas al iniciar la aplicación.
- Agregar tareas.
- Actualizar tareas.
- Cambiar el estado de completado.
- Eliminar tareas.
- Actualizar el estado reactivo después de las operaciones en la base de datos.

La interfaz consume este proveedor y se actualiza cuando cambia la información.

**Services – Acceso a datos**

Archivo: `lib/services/database_service.dart`

Contiene la clase `DatabaseService`, responsable de administrar la base de datos SQLite.

Se implementó como singleton mediante `DatabaseService.instance` para reutilizar una única instancia de acceso a la base de datos.

Incluye las operaciones:

- `insertarTarea()`
- `obtenerTareas()`
- `actualizarTarea()`
- `eliminarTarea()`

**Services – Procesamiento en segundo plano**

Archivo: `lib/services/processing_service.dart`

Contiene la clase `ProcessingService`, encargada de ejecutar el procesamiento artificial de 100,000 registros.

Se utiliza la función `compute()` de Flutter para ejecutar el procesamiento en un Isolate separado del hilo principal.

Esto permite mantener la interfaz disponible mientras se ejecuta el trabajo.

**Screens – Interfaz de usuario**

Archivo: `lib/screens/tasks_screen.dart`

Contiene la pantalla principal de la aplicación.

Es responsable de mostrar las tareas, permitir las operaciones CRUD y presentar la sección de procesamiento de datos.

También muestra un indicador de carga durante el procesamiento y una notificación cuando finaliza.

**Main – Punto de entrada**

Archivo: `lib/main.dart`

Inicializa la aplicación y configura `ProviderScope`, necesario para que Riverpod esté disponible en el árbol de widgets.

También configura el tema visual y establece `TasksScreen` como pantalla principal.

---

## 4. Decisiones técnicas y suposiciones de diseño

### 4.1. Almacenamiento local y funcionamiento offline

Se eligió SQLite mediante el paquete `sqflite` para almacenar las tareas directamente en el dispositivo.

La decisión permite que las operaciones principales no dependan de servicios externos ni de una conexión a Internet.

La aplicación conserva los datos después de cerrarse y volver a abrirse.

**Suposición de diseño:** la información se administra localmente en un solo dispositivo. No se implementó sincronización con servidores ni entre dispositivos porque no forma parte de la funcionalidad desarrollada.

### 4.2. Modelo de datos

Cada tarea utiliza los siguientes campos:

| Campo | Tipo | Descripción |
|---|---|---|
| id | TEXT | Identificador único |
| titulo | TEXT | Título de la tarea |
| descripcion | TEXT | Descripción de la tarea |
| completado | INTEGER | Estado de la tarea: 0 o 1 |
| fechaCreacion | TEXT | Fecha de creación en formato ISO 8601 |

Se utiliza UUID para generar identificadores únicos.

El estado booleano `completado` se convierte a entero al almacenarse en SQLite y se transforma nuevamente a booleano al recuperar los datos.

### 4.3. Administración del estado con Riverpod

Se eligió Riverpod para separar la lógica de administración de tareas de la interfaz de usuario.

Se implementó `AsyncNotifierProvider` porque las operaciones de consulta y modificación de datos requieren operaciones asíncronas.

El estado utiliza `AsyncValue` para representar:

- Carga de información.
- Información disponible.
- Errores durante las operaciones.

De esta manera, la pantalla puede reaccionar a los cambios sin administrar directamente las consultas SQL.

### 4.4. Procesamiento en segundo plano

Para cumplir con el procesamiento de 100,000 registros se implementó `compute()`.

El trabajo se ejecuta en una función independiente que recibe la cantidad de registros y devuelve un resumen del procesamiento.

Cada registro artificial contiene:

- Identificador.
- Título.
- Estado de completado.

El procesamiento clasifica los registros entre completados y pendientes.

Se utiliza un indicador de carga indeterminado porque el servicio devuelve los resultados cuando termina el procesamiento, no porcentajes parciales de avance.

### 4.5. Interfaz de usuario

Se utilizó Material Design 3 para construir una interfaz sencilla y funcional.

La pantalla principal integra:

- Sección de procesamiento de datos.
- Botón para iniciar el procesamiento.
- Indicador de carga.
- Resumen de resultados.
- Listado de tareas.
- Acciones para crear, editar, completar y eliminar tareas.

---

## 5. Funcionalidades implementadas

### Gestión de tareas (CRUD)

La aplicación permite:

1. Crear una tarea con título y descripción.
2. Consultar las tareas almacenadas.
3. Editar una tarea existente.
4. Marcar una tarea como completada o pendiente.
5. Eliminar una tarea.

### Persistencia de información

Los datos se almacenan en SQLite y permanecen disponibles después de cerrar la aplicación.

### Procesamiento de 100,000 registros

La aplicación permite iniciar el procesamiento de 100,000 registros artificiales.

Al finalizar, muestra el total procesado y la clasificación de los registros.

**Resultado obtenido durante las pruebas:**

| Indicador | Resultado |
|---|---:|
| Total procesados | 100,000 |
| Completados | 50,000 |
| Pendientes | 50,000 |

También se muestra una notificación de éxito al terminar.

---

## 6. Instalación y ejecución

### Requisitos previos

- Flutter SDK instalado.
- Dart SDK incluido con Flutter.
- Android Studio o Visual Studio Code.
- Emulador Android o dispositivo físico.
- Windows, macOS o Linux compatible con Flutter.

### 6.1. Obtener las dependencias

Abrir una terminal en la carpeta principal del proyecto y ejecutar:

```bash
flutter pub get
```

### 6.2. Verificar el entorno

```bash
flutter doctor
```

### 6.3. Consultar dispositivos disponibles

```bash
flutter devices
```

### 6.4. Ejecutar la aplicación

Para ejecutar en el dispositivo disponible:

```bash
flutter run
```

Para ejecutar específicamente en el emulador utilizado durante el desarrollo:

```bash
flutter run -d emulator-5554
```

---

## 7. Pruebas y validaciones

Durante el desarrollo se realizaron pruebas para comprobar el funcionamiento de la aplicación.

### Pruebas funcionales

- Creación de tareas.
- Consulta de tareas.
- Edición de tareas.
- Eliminación de tareas.
- Cambio del estado de completado.
- Persistencia de datos al cerrar y volver a abrir la aplicación.
- Procesamiento de 100,000 registros artificiales.

### Pruebas automatizadas

Se ejecutó:

```bash
flutter test
```

**Resultado obtenido:**

9 pruebas aprobadas.

### Análisis estático

Se ejecutó:

```bash
flutter analyze
```

El análisis no reportó errores de compilación o análisis. Se identificaron avisos informativos relacionados con el uso de `print` en el archivo de demostración y el aviso de obsolescencia de `material.dart` correspondiente a la versión de Flutter utilizada.

---

## 8. Ejercicios de programación y SQL

La carpeta `lib/ejercicios/` contiene las soluciones de los ejercicios de lógica de programación.

- **Ejercicio 1:** invertir cada palabra de una cadena conservando el orden de las palabras.
- **Ejercicio 2:** filtrar los números pares únicos de una lista.
- **Ejercicio 3:** encontrar números primos gemelos dentro de un rango.
- **Ejercicio 4:** determinar si existe una combinación que alcance un valor objetivo.

La carpeta `sql/` contiene:

- `ejercicio5.sql`: consulta SQL del ejercicio de préstamos.
- `probar_sql.py`: archivo de apoyo para probar la consulta utilizando SQLite.

---

## 9. Uso de herramientas de Inteligencia Artificial

Durante el desarrollo del proyecto se utilizó ChatGPT como herramienta complementaria de consulta técnica.

Su uso se limitó a resolver dudas puntuales, consultar alternativas de implementación y obtener orientación sobre determinados errores y conceptos de Flutter.

Las decisiones de diseño, integración, adaptación del código, configuración del entorno y validación funcional formaron parte del proceso de desarrollo del autor.

La aplicación fue ejecutada y probada en un emulador Android, verificando las funcionalidades implementadas y el cumplimiento de los requisitos de la prueba técnica.

## 10. Autoría y responsabilidad del proyecto

**Desarrollado por: Axel Carrillo**

Proyecto realizado como parte de la prueba técnica de **Grupo Tecnológico SORAH**.

**Tecnologías principales:** Flutter, Dart, Riverpod y SQLite.

**Tipo de aplicación:** Gestión de tareas con arquitectura Offline-First.