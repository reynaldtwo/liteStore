// dart format off\n// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get homeInventoryTab => 'Inventario';

  @override
  String get homeReportsTab => 'Reportes';

  @override
  String get homeSettingsTab => 'Ajustes';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingBack => 'Atras';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingFinish => 'Finalizar';

  @override
  String get onboardingWelcomeTitle => 'Bienvenido a Nubiqta';

  @override
  String get onboardingWelcomeBody =>
      'La forma mas inteligente de gestionar tu inventario y potenciar tu negocio. Empecemos.';

  @override
  String get onboardingLanguageLabel => 'Elegi tu idioma';

  @override
  String get onboardingOfflineTitle => 'Siempre disponible, sin limite';

  @override
  String get onboardingOfflineBody =>
      'Sin internet? Ningun problema. Segui trabajando sin interrupciones estes donde estes.';

  @override
  String get onboardingInventoryTitle => 'Inventario sin esfuerzo';

  @override
  String get onboardingInventoryBody =>
      'Controla, actualiza y analiza tu stock con una experiencia fluida y ultrarrapida.';

  @override
  String get languageSpanish => 'Espanol';

  @override
  String get languageEnglish => 'Ingles';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsBrandTitle => 'Nubiqta';

  @override
  String get settingsBrandTag => 'MVP';

  @override
  String get settingsLanguageTitle => 'Idioma';

  @override
  String get settingsLanguageSubtitle => 'Cambia el idioma de la app';

  @override
  String get settingsBrandSubtitle => 'Inventario y reportes sin internet';

  @override
  String get settingsProfileTitle => 'Perfil';

  @override
  String get settingsProfileSubtitle => 'Edita tu perfil basico';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profilePersonNameLabel => 'Tu nombre';

  @override
  String get profileBusinessNameLabel => 'Nombre del negocio (opcional)';

  @override
  String get profileSectionIdentity => 'Identidad';

  @override
  String get profileHeaderNoName =>
      'Configura tu perfil para personalizar la experiencia.';

  @override
  String profileHeaderWithName(Object name) {
    return 'Listo, $name. Mantengamos tu negocio bajo control.';
  }

  @override
  String get profileSave => 'Guardar perfil';

  @override
  String get profileNameRequired => 'El nombre es obligatorio';

  @override
  String get inventoryTitle => 'Inventario';

  @override
  String get reportsTitle => 'Reportes';

  @override
  String get reportsStatsTitle => 'Estadisticas';

  @override
  String get reportsStatsOpenTooltip => 'Comparar reportes';

  @override
  String get reportsStatsNeedTwoReportsMessage =>
      'Necesitas al menos 2 reportes guardados para comparar.';

  @override
  String get reportsStatsNeedTwoReportsInRangeMessage =>
      'Necesitas al menos 2 reportes dentro del rango seleccionado.';

  @override
  String get reportsStatsModeCompareLabel => 'Comparacion manual';

  @override
  String get reportsStatsModeRangeLabel => 'Rango de fechas';

  @override
  String get reportsStatsRangeFromLabel => 'Desde';

  @override
  String get reportsStatsRangeToLabel => 'Hasta';

  @override
  String get reportsStatsRangeNotSet => 'Sin definir';

  @override
  String get reportsStatsRangeClearAction => 'Limpiar rango';

  @override
  String reportsStatsReportsInScope(int count) {
    return '$count reportes en alcance';
  }

  @override
  String reportsStatsRangeAutoCompare(Object latest, Object oldest) {
    return 'Comparando el mas reciente ($latest) contra el mas antiguo ($oldest) en este rango.';
  }

  @override
  String get reportsStatsCurrentReportLabel => 'Reporte actual';

  @override
  String get reportsStatsBaselineReportLabel => 'Reporte base';

  @override
  String get reportsStatsDeltaTitle => 'Que aumento o disminuyo';

  @override
  String get reportsStatsProductsDeltaLabel => 'Variacion de productos';

  @override
  String get reportsStatsQuantityDeltaLabel => 'Variacion de cantidad';

  @override
  String get reportsStatsCostDeltaLabel => 'Variacion de costo';

  @override
  String get reportsStatsSaleDeltaLabel => 'Variacion de venta';

  @override
  String get reportsStatsChangesTitle => 'Productos con movimiento';

  @override
  String get reportsStatsProductsIncreased => 'Productos que aumentaron';

  @override
  String get reportsStatsProductsDecreased => 'Productos que disminuyeron';

  @override
  String get reportsStatsProductsUnchanged => 'Productos sin cambios';

  @override
  String get reportsStatsProductsAdded => 'Productos agregados';

  @override
  String get reportsStatsProductsRemoved => 'Productos eliminados';

  @override
  String get reportsStatsMinimumTitle => 'Cumplimiento de stock minimo';

  @override
  String get reportsStatsNoMinimumData =>
      'No hay productos con stock minimo en el reporte actual.';

  @override
  String get reportsSummaryTitle => 'Resumen';

  @override
  String get reportsSavedHistoryTitle => 'Reportes guardados';

  @override
  String get reportsSavedHistoryEmpty => 'Todavia no hay reportes guardados.';

  @override
  String get reportsSavedOpenHint =>
      'Toca un reporte guardado para verlo o usa el icono PDF para exportarlo.';

  @override
  String get reportsSavedDetailTitle => 'Detalle de reporte guardado';

  @override
  String get reportsSavedDetailEmpty =>
      'Este reporte no tiene datos validos para mostrar.';

  @override
  String get reportsEmptyMessage => 'No hay productos para generar reporte.';

  @override
  String get reportsReadOnlyHint =>
      'Lista de solo lectura. Solo se puede eliminar.';

  @override
  String get reportsExportTooltip => 'Exportar PDF';

  @override
  String get reportsExportSuccess => 'Reporte exportado a PDF.';

  @override
  String get reportsDeleteConfirmTitle => 'Eliminar producto del reporte';

  @override
  String get reportsDeleteConfirmBody =>
      'Seguro que queres eliminar este producto?';

  @override
  String get reportsPdfTitle => 'Reporte de inventario';

  @override
  String get reportsGeneratedAtLabel => 'Generado en';

  @override
  String get reportsColumnName => 'Nombre';

  @override
  String get reportsColumnQuantity => 'Cantidad';

  @override
  String get reportsColumnCost => 'Costo';

  @override
  String get reportsColumnSale => 'Venta';

  @override
  String get reportsTotalProductsLabel => 'Total de productos';

  @override
  String get reportsTotalQuantityLabel => 'Cantidad total';

  @override
  String get reportsTotalCostLabel => 'Costo total';

  @override
  String get reportsTotalSaleLabel => 'Venta total';

  @override
  String get greetingMorning => 'Buenos dias';

  @override
  String get greetingAfternoon => 'Buenas tardes';

  @override
  String get greetingEvening => 'Buenas noches';

  @override
  String greetingNoName(Object greeting) {
    return '$greeting.';
  }

  @override
  String greetingWithName(Object greeting, Object name) {
    return '$greeting, $name. Espero que estes bien.';
  }

  @override
  String get inventorySearchHint => 'Buscar por nombre del producto';

  @override
  String get inventoryEmptyMessage =>
      'No hay productos. Agrega tu primer producto.';

  @override
  String get inventoryNoResultsMessage => 'No hay productos que coincidan.';

  @override
  String get inventoryDeleteConfirmTitle => 'Eliminar producto';

  @override
  String get inventoryDeleteConfirmBody =>
      'Seguro que queres eliminar este producto?';

  @override
  String get productCreateTitle => 'Nuevo producto';

  @override
  String get productEditTitle => 'Editar producto';

  @override
  String get productDelete => 'Eliminar';

  @override
  String get productDeleteConfirmTitle => 'Eliminar producto';

  @override
  String get productDeleteConfirmBody => 'Esta accion no se puede deshacer.';

  @override
  String get productNameLabel => 'Nombre del producto';

  @override
  String get productQuantityLabel => 'Cantidad';

  @override
  String get productCostPriceLabel => 'Costo';

  @override
  String get productSalePriceLabel => 'Precio de venta';

  @override
  String get productMinimumStockLabel => 'Stock minimo (opcional)';

  @override
  String get productSectionBasics => 'Datos base';

  @override
  String get productSectionPricing => 'Precios';

  @override
  String get productSectionImage => 'Imagen';

  @override
  String get productImageLabel => 'Imagen del producto (opcional)';

  @override
  String get productImageCamera => 'Camara';

  @override
  String get productImageGallery => 'Galeria';

  @override
  String get productImageRemove => 'Quitar imagen';

  @override
  String get productImageEmpty => 'No hay imagen seleccionada.';

  @override
  String get productQuantityPrefix => 'Cantidad';

  @override
  String get productCostPrefix => 'Costo';

  @override
  String get productSalePrefix => 'Venta';

  @override
  String get productMinimumPrefix => 'Minimo';

  @override
  String get stockLowLabel => 'Stock bajo';

  @override
  String get stockNegativeLabel => 'Stock negativo';

  @override
  String get stockIncrease => 'Aumentar stock';

  @override
  String get stockDecrease => 'Disminuir stock';

  @override
  String get actionSave => 'Guardar';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String get feedbackProductCreated => 'Producto creado correctamente.';

  @override
  String get feedbackProductUpdated => 'Producto actualizado correctamente.';

  @override
  String get feedbackProductDeleted => 'Producto eliminado correctamente.';

  @override
  String get feedbackProfileSaved => 'Perfil guardado correctamente.';

  @override
  String get feedbackLanguageChanged => 'Idioma actualizado.';

  @override
  String get feedbackStockAdjusted => 'Stock actualizado.';

  @override
  String get feedbackStockAdjustedNegative =>
      'Stock actualizado y ahora es negativo.';

  @override
  String get feedbackFixFormErrors => 'Corregi los errores del formulario.';

  @override
  String get errorGeneric => 'Ocurrio un error.';

  @override
  String get errorInvalidName => 'Ingresa un nombre de producto valido.';

  @override
  String get errorProductNameTooLong =>
      'El nombre no puede superar 80 caracteres.';

  @override
  String get errorInvalidQuantity => 'Ingresa una cantidad valida.';

  @override
  String get errorQuantityOutOfRange =>
      'La cantidad debe estar entre -999999 y 999999.';

  @override
  String get errorInvalidDecimalPrecision => 'Usa hasta 3 decimales.';

  @override
  String get errorInvalidMinimumStock => 'Ingresa un stock minimo valido.';

  @override
  String get errorInvalidCostPrice => 'Ingresa un costo valido.';

  @override
  String get errorInvalidSalePrice => 'Ingresa un precio de venta valido.';

  @override
  String get errorImagePickFailed => 'No se pudo cargar la imagen.';

  @override
  String get errorProductNotFound => 'No se encontro el producto.';

  @override
  String get errorInventoryLoad => 'No se pudo cargar el inventario.';

  @override
  String get errorProfileLoad => 'No se pudo cargar el perfil.';

  @override
  String get errorProfileSave => 'No se pudo guardar el perfil.';

  @override
  String get errorProfileNameTooLong =>
      'El nombre no puede superar 80 caracteres.';

  @override
  String get errorProfileBusinessNameTooLong =>
      'El nombre del negocio no puede superar 120 caracteres.';
}
