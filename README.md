#  To-do App Flutter

Aplicación móvil de gestión de tareas (To-Do List) desarrollada en flutter con gestion de estado y ademas persistencia local con sqflite

## Características

-  **CRUD Completo**: Crear, leer, actualizar y eliminar tareas
-  **Persistencia Local**: SQLite para almacenamiento permanente
-  **Gestión de Estado**: Riverpod (StateNotifier)
-  **UI/UX Moderna**: Diseño atractivo y animaciones fluidas
-  **Filtros**: Ver todas, completadas o pendientes
-  **Estadísticas**: Contador de tareas en tiempo real
-  **Deslizar para eliminar**: Gesture con Slidable
-  **Splash Screen**: Pantalla de carga animada
-  **Clean Architecture**: Separación de capas (Domain, Data, Presentation)

##  Tecnologías

- **Flutter** ^3.0.0
- **Riverpod** ^2.5.1 (State Management)
- **SQLite** (sqflite ^2.3.3)
- **Google Fonts** ^6.2.1
- **Flutter Slidable** ^3.1.0
- **Intl** ^0.19.0

##  Requisitos

- Flutter SDK >=3.0.0
- Dart SDK >=3.0.0
- Android Studio / Xcode (para emuladores)
- Dispositivo físico o emulador

##  Instalación

1. **Clonar el repositorio**
```bash
git clone 
cd todo_app_flutter
```

2. **Instalar dependencias**
```bash
flutter pub get
```

3. **Ejecutar la aplicación**
```bash
flutter run
```


## Patrones Utilizados

- **Clean Architecture**: Separación de responsabilidades en capas
- **Repository Pattern**: Abstracción de fuentes de datos
- **State Management**: Riverpod con StateNotifier
- **Dependency Injection**: Providers de Riverpod

##  Testing
```bash
# Ejecutar tests
flutter test

# Analizar código
flutter analyze
```

##  Build
```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

Adjuntare video de evidencia a Aura.

## Funcionalidades Completadas

- [x] Persistencia de datos con SQLite
- [x] CRUD completo de tareas
- [x] Gestión de estado con Riverpod
- [x] Marcar tareas como completadas
- [x] Editar tareas existentes
- [x] Eliminar tareas (con confirmación)
- [x] Filtros (Todas, Completadas, Pendientes)
- [x] Estadísticas en tiempo real
- [x] Deslizar para eliminar
- [x] Validación de formularios
- [x] Manejo de errores
- [x] Empty states
- [x] Splash screen animado
- [x] UI responsive y atractiva

## MIT License ##