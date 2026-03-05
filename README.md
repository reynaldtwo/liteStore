# Nubiqta

Nubiqta es una app Flutter offline-first para control de inventario local, sin login, con persistencia en SQLite (`sqflite`), reportes guardados y exportacion a PDF.

## Estado del proyecto

MVP funcional implementado con:

- Onboarding inicial con seleccion de idioma (ES/EN)
- Inventario local (crear, editar, eliminar, busqueda)
- Ajuste rapido de stock
- Stock bajo y stock negativo con senalizacion
- Perfil local (nombre y negocio opcional)
- Reportes guardados en base de datos
- Exportacion PDF desde reporte actual y reportes guardados
- Pagina de estadisticas con:
  - comparacion manual (2 reportes)
  - comparacion por rango de fechas

## Stack tecnico

- Flutter + Dart
- `flutter_bloc` para estado
- `sqflite` para datos de negocio locales
- `shared_preferences` para configuraciones livianas
- `intl` + `l10n` (`arb`) para internacionalizacion
- `pdf` + `printing` para exportacion y vista previa PDF

## Arquitectura

Arquitectura modular por features, con separacion por capas:

- `domain`: entidades y contratos
- `data`: repositorios e implementaciones
- `presentation`: pages, widgets, bloc/cubit
- `core`: DI, DB, startup, feedback, atoms UI

Ruta principal del codigo:

- `lib/features/`
- `lib/core/`
- `lib/l10n/`

## Requisitos

- Flutter estable (local actual: 3.38.9)
- Dart SDK compatible con `^3.10.8`
- Android Studio / Xcode (segun plataforma)

## Configuracion local

```bash
flutter pub get
flutter gen-l10n
```

## Ejecutar app

Sin flavors (build estandar).

```bash
flutter run
```

Para un emulador Android especifico:

```bash
flutter devices
flutter run -d <device_id>
```

## Build APK

```bash
flutter build apk --release
```

Salida:

- `build/app/outputs/flutter-apk/app-release.apk`

## Analisis y pruebas

```bash
flutter analyze --no-pub
flutter test --no-pub
flutter test integration_test -d macos
```

Nota: en algunos entornos puede existir un mismatch de toolchain/FVM para ciertos widget tests.

## Base de datos local

La base se define en:

- `lib/core/db/nubiqta_local_datasource.dart`

Diseno actual sin estrategia de migraciones versionadas (definicion final unica).

## Recursos de UI/UX

Documentacion extendida UI/UX para desarrollo:

- `UI_UX_DOCUMENTATION.md`

