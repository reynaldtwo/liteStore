# Nubiqta UI/UX Documentation

## 1) Objetivo
Este documento describe el estado actual de UI/UX de Nubiqta despues del refactor atomico.
Es una guia operativa para mantener consistencia visual, estructura de pantallas y reglas de experiencia.

## 2) Principios UX actuales
- Flujo sin login y sin friccion.
- Offline-first para todo flujo principal.
- Material 3 limpio y profesional, sin gradientes.
- Feedback visible + haptico en acciones importantes.
- Textos centralizados en l10n (ES/EN).
- Reutilizacion de componentes atomicos para reducir duplicacion.

## 3) Sistema visual
- Theme base: Material 3 light.
- Seed color: `Color(0xFF4F6148)`.
- AppBar plana, cards con bordes suaves, inputs filled, botones consistentes.
- Sin sistema de tokens custom tipado (no `AppColors`, `AppSpacing`, etc.).
- Semantica visual por color para success/warning/error via `ColorScheme`.

Archivo principal de tema:
- `lib/app/view/app.dart`

## 4) Arquitectura UI (Atomic-oriented)
### 4.1 Atoms (core reutilizable)
Ubicacion:
- `lib/core/ui/atoms/app_section_card.dart`
- `lib/core/ui/atoms/app_metric_chip.dart`
- `lib/core/ui/atoms/app_status_chip.dart`
- `lib/core/ui/atoms/app_empty_state_card.dart`

### 4.2 Feature widgets (molecules/organisms)
Ubicacion:
- Inventario:
  - `lib/features/inventory/presentation/widgets/inventory_search_field.dart`
  - `lib/features/inventory/presentation/widgets/inventory_empty_state.dart`
  - `lib/features/inventory/presentation/widgets/inventory_greeting_header.dart`
  - `lib/features/inventory/presentation/widgets/product_image_thumbnail.dart`
  - `lib/features/inventory/presentation/widgets/product_tile.dart`
  - `lib/features/inventory/presentation/widgets/product_form_view.dart`
- Onboarding:
  - `lib/features/onboarding/presentation/widgets/onboarding_view_parts.dart`
- Reportes:
  - `lib/features/reports/presentation/widgets/reports_panels.dart`
  - `lib/features/reports/presentation/widgets/reports_stats_panels.dart`

### 4.3 Pages (orquestacion)
Ubicacion:
- `lib/features/onboarding/presentation/pages/onboarding_page.dart`
- `lib/features/home/presentation/pages/home_shell_page.dart`
- `lib/features/inventory/presentation/pages/inventory_page.dart`
- `lib/features/inventory/presentation/pages/product_form_page.dart`
- `lib/features/reports/presentation/pages/reports_page.dart`
- `lib/features/reports/presentation/pages/reports_stats_page.dart`
- `lib/features/settings/presentation/pages/settings_page.dart`
- `lib/features/profile/presentation/pages/profile_page.dart`

## 5) Navegacion
No se usan rutas nombradas.
Se usa `MaterialPageRoute` e `IndexedStack` en home.

Flujo:
1. App inicia y `StartupCubit` decide onboarding o home.
2. Onboarding (si aplica) -> complete -> Home.
3. Home tabs:
- Inventario
- Reportes
- Ajustes
4. Desde Ajustes: Perfil.
5. Desde Reportes: Estadisticas.
6. Desde Inventario: formulario crear/editar.

## 6) Onboarding
Archivos:
- `lib/features/onboarding/presentation/pages/onboarding_page.dart`
- `lib/features/onboarding/presentation/widgets/onboarding_view_parts.dart`
- `lib/features/onboarding/presentation/cubit/onboarding_cubit.dart`
- `lib/features/onboarding/presentation/cubit/onboarding_state.dart`

Reglas:
- 3 pasos.
- Skip disponible.
- Paso 1 requiere idioma para habilitar next.
- Persistencia de completion.
- Seleccion de idioma aplicada en runtime.

## 7) Inventario
Archivos:
- `lib/features/inventory/presentation/pages/inventory_page.dart`
- `lib/features/inventory/presentation/widgets/inventory_greeting_header.dart`
- `lib/features/inventory/presentation/widgets/inventory_search_field.dart`
- `lib/features/inventory/presentation/widgets/inventory_empty_state.dart`
- `lib/features/inventory/presentation/widgets/product_tile.dart`

Comportamiento:
- Header con saludo dinamico por hora y nombre.
- Busqueda con clear.
- Empty state para lista vacia y para no resultados.
- FAB para crear producto.
- Refresh manual y pull-to-refresh.
- Actualizacion optimista al crear.

## 8) Producto (form y tile)
Archivos:
- `lib/features/inventory/presentation/pages/product_form_page.dart`
- `lib/features/inventory/presentation/widgets/product_form_view.dart`
- `lib/features/inventory/presentation/widgets/product_image_thumbnail.dart`
- `lib/features/inventory/presentation/widgets/product_tile.dart`
- `lib/features/inventory/presentation/validators/product_form_validator.dart`
- `lib/features/inventory/presentation/models/product_form_result.dart`

Reglas UX y validacion:
- Nombre requerido, max 80.
- Cantidad decimal con hasta 3 decimales, permite negativo.
- Costo y precio venta requeridos, no negativos.
- Stock minimo opcional, no negativo.
- Imagen desde camara/galeria + remove.
- Guardar con feedback.
- Delete con confirmacion.

Indicadores de estado en tile:
- `quantity < 0` => stock negativo (prioridad alta).
- `quantity <= minimum_stock` => stock bajo (si no esta negativo).

## 9) Reportes y PDF
Archivos:
- `lib/features/reports/presentation/pages/reports_page.dart`
- `lib/features/reports/presentation/widgets/reports_panels.dart`
- `lib/features/reports/presentation/utils/reports_pdf_builder.dart`

Comportamiento:
- Vista de reporte solo lectura (delete permitido).
- Exportacion a PDF.
- Al exportar, se guarda snapshot en DB.
- Historial de reportes recientes visible.

## 10) Estadisticas de reportes
Archivos:
- `lib/features/reports/presentation/pages/reports_stats_page.dart`
- `lib/features/reports/presentation/widgets/reports_stats_panels.dart`
- `lib/features/reports/domain/services/report_stats_calculator.dart`

Comportamiento:
- Comparacion entre reporte actual y baseline.
- Deltas de productos/cantidad/costo/venta.
- Conteos de aumentos/disminuciones/agregados/removidos.
- Porcentaje de incumplimiento de minimo.
- Requiere al menos 2 reportes.

## 11) Settings y Perfil
Archivos:
- `lib/features/settings/presentation/pages/settings_page.dart`
- `lib/features/settings/presentation/cubit/locale_cubit.dart`
- `lib/features/profile/presentation/pages/profile_page.dart`
- `lib/features/profile/presentation/cubit/profile_cubit.dart`
- `lib/features/profile/presentation/validators/profile_validator.dart`

Comportamiento:
- Cambio de idioma en runtime.
- Logo en card de marca.
- Textos de marca localizados (sin hardcode de etiquetas UI).
- Perfil editable local con validaciones.

## 12) Feedback visual y haptico
Archivos:
- `lib/core/feedback/ui_feedback.dart`
- `lib/core/feedback/haptic_service.dart`
- `lib/core/feedback/system_haptic_service.dart`

Matriz:
- success: guardar/editar/eliminar/exportar.
- warning: validaciones o stock negativo.
- error: fallos de persistencia/flujo.
- selection: cambios ligeros (ej. idioma, tabs).

## 13) Localizacion
Archivos fuente:
- `lib/l10n/arb/app_es.arb`
- `lib/l10n/arb/app_en.arb`

Archivos generados:
- `lib/l10n/gen/app_localizations.dart`
- `lib/l10n/gen/app_localizations_es.dart`
- `lib/l10n/gen/app_localizations_en.dart`

Regla:
- Todo texto visible debe venir de l10n.

## 14) Persistencia local que impacta UX
Archivos:
- `lib/core/db/nubiqta_local_datasource.dart`
- `lib/features/inventory/data/repositories/inventory_repository.dart`
- `lib/features/profile/data/repositories/profile_repository.dart`
- `lib/features/reports/data/repositories/reports_repository.dart`
- `lib/features/settings/data/repositories/settings_repository.dart`

Stores:
- SQLite: products, user_profile, reports.
- SharedPreferences: locale + onboarding completed.

## 15) Rutas de archivos involucrados (lista consolidada)
### App y core
- `lib/main.dart`
- `lib/bootstrap.dart`
- `lib/app/app.dart`
- `lib/app/view/app.dart`
- `lib/core/di/injection.dart`
- `lib/core/startup/startup_cubit.dart`
- `lib/core/startup/startup_state.dart`
- `lib/core/db/nubiqta_local_datasource.dart`
- `lib/core/feedback/haptic_service.dart`
- `lib/core/feedback/system_haptic_service.dart`
- `lib/core/feedback/ui_feedback.dart`
- `lib/core/ui/atoms/app_empty_state_card.dart`
- `lib/core/ui/atoms/app_metric_chip.dart`
- `lib/core/ui/atoms/app_section_card.dart`
- `lib/core/ui/atoms/app_status_chip.dart`

### Home
- `lib/features/home/presentation/pages/home_shell_page.dart`

### Onboarding
- `lib/features/onboarding/presentation/cubit/onboarding_cubit.dart`
- `lib/features/onboarding/presentation/cubit/onboarding_state.dart`
- `lib/features/onboarding/presentation/pages/onboarding_page.dart`
- `lib/features/onboarding/presentation/widgets/onboarding_view_parts.dart`

### Inventory
- `lib/features/inventory/domain/entities/product.dart`
- `lib/features/inventory/domain/errors/inventory_exception.dart`
- `lib/features/inventory/domain/repositories/i_inventory_repository.dart`
- `lib/features/inventory/data/repositories/inventory_repository.dart`
- `lib/features/inventory/presentation/bloc/inventory_bloc.dart`
- `lib/features/inventory/presentation/bloc/inventory_event.dart`
- `lib/features/inventory/presentation/bloc/inventory_state.dart`
- `lib/features/inventory/presentation/models/product_form_result.dart`
- `lib/features/inventory/presentation/pages/inventory_page.dart`
- `lib/features/inventory/presentation/pages/product_form_page.dart`
- `lib/features/inventory/presentation/utils/inventory_error_localizer.dart`
- `lib/features/inventory/presentation/validators/product_form_validator.dart`
- `lib/features/inventory/presentation/widgets/inventory_empty_state.dart`
- `lib/features/inventory/presentation/widgets/inventory_greeting_header.dart`
- `lib/features/inventory/presentation/widgets/inventory_search_field.dart`
- `lib/features/inventory/presentation/widgets/product_form_view.dart`
- `lib/features/inventory/presentation/widgets/product_image_thumbnail.dart`
- `lib/features/inventory/presentation/widgets/product_tile.dart`

### Profile
- `lib/features/profile/domain/entities/user_profile.dart`
- `lib/features/profile/domain/repositories/i_profile_repository.dart`
- `lib/features/profile/data/repositories/profile_repository.dart`
- `lib/features/profile/presentation/cubit/profile_cubit.dart`
- `lib/features/profile/presentation/cubit/profile_state.dart`
- `lib/features/profile/presentation/pages/profile_page.dart`
- `lib/features/profile/presentation/validators/profile_validator.dart`

### Settings
- `lib/features/settings/domain/entities/app_settings.dart`
- `lib/features/settings/domain/repositories/i_settings_repository.dart`
- `lib/features/settings/data/repositories/settings_repository.dart`
- `lib/features/settings/presentation/cubit/locale_cubit.dart`
- `lib/features/settings/presentation/pages/settings_page.dart`

### Reports
- `lib/features/reports/domain/entities/report_comparison_stats.dart`
- `lib/features/reports/domain/entities/report_record.dart`
- `lib/features/reports/domain/entities/report_snapshot_product.dart`
- `lib/features/reports/domain/repositories/i_reports_repository.dart`
- `lib/features/reports/domain/services/report_stats_calculator.dart`
- `lib/features/reports/data/repositories/reports_repository.dart`
- `lib/features/reports/presentation/pages/reports_page.dart`
- `lib/features/reports/presentation/pages/reports_stats_page.dart`
- `lib/features/reports/presentation/utils/reports_pdf_builder.dart`
- `lib/features/reports/presentation/widgets/reports_panels.dart`
- `lib/features/reports/presentation/widgets/reports_stats_panels.dart`

### L10n
- `lib/l10n/l10n.dart`
- `lib/l10n/arb/app_es.arb`
- `lib/l10n/arb/app_en.arb`
- `lib/l10n/gen/app_localizations.dart`
- `lib/l10n/gen/app_localizations_es.dart`
- `lib/l10n/gen/app_localizations_en.dart`

## 16) Reglas de mantenimiento
1. Evitar hardcodes de texto en UI; usar l10n.
2. Evitar colores hardcodeados fuera del theme global.
3. Extraer componentes cuando una page mezcle orquestacion + render pesado.
4. Mantener archivos de presentacion pequenos y con responsabilidad unica.
5. Validar siempre con:
- `flutter analyze`
- `flutter test`
- `flutter test integration_test -d macos`
