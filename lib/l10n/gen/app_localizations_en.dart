// dart format off\n// coverage:ignore-file

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get homeInventoryTab => 'Inventory';

  @override
  String get homeReportsTab => 'Reports';

  @override
  String get homeSettingsTab => 'Settings';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingFinish => 'Finish';

  @override
  String get onboardingWelcomeTitle => 'Welcome to Nubiqta';

  @override
  String get onboardingWelcomeBody =>
      'The smartest way to manage your inventory and supercharge your business. Start now.';

  @override
  String get onboardingLanguageLabel => 'Choose your language';

  @override
  String get onboardingOfflineTitle => 'Always Available, Offline';

  @override
  String get onboardingOfflineBody =>
      'No internet? No problem. Keep working without interruptions anywhere.';

  @override
  String get onboardingInventoryTitle => 'Effortless Inventory';

  @override
  String get onboardingInventoryBody =>
      'Track, update, and analyze your stock with a seamless, lightning-fast experience.';

  @override
  String get languageSpanish => 'Spanish';

  @override
  String get languageEnglish => 'English';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsBrandTitle => 'Nubiqta';

  @override
  String get settingsBrandTag => 'MVP';

  @override
  String get settingsLanguageTitle => 'Language';

  @override
  String get settingsLanguageSubtitle => 'Change the app language';

  @override
  String get settingsBrandSubtitle => 'Offline inventory and reports';

  @override
  String get settingsProfileTitle => 'Profile';

  @override
  String get settingsProfileSubtitle => 'Edit your basic profile';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profilePersonNameLabel => 'Your name';

  @override
  String get profileBusinessNameLabel => 'Business name (optional)';

  @override
  String get profileSectionIdentity => 'Identity';

  @override
  String get profileHeaderNoName =>
      'Set your profile to personalize your experience.';

  @override
  String profileHeaderWithName(Object name) {
    return 'Ready, $name. Let\'s keep your business under control.';
  }

  @override
  String get profileSave => 'Save profile';

  @override
  String get profileNameRequired => 'Name is required';

  @override
  String get inventoryTitle => 'Inventory';

  @override
  String get reportsTitle => 'Reports';

  @override
  String get reportsStatsTitle => 'Statistics';

  @override
  String get reportsStatsOpenTooltip => 'Compare reports';

  @override
  String get reportsStatsNeedTwoReportsMessage =>
      'You need at least 2 saved reports to compare.';

  @override
  String get reportsStatsNeedTwoReportsInRangeMessage =>
      'You need at least 2 reports inside the selected range.';

  @override
  String get reportsStatsModeCompareLabel => 'Manual compare';

  @override
  String get reportsStatsModeRangeLabel => 'Date range';

  @override
  String get reportsStatsRangeFromLabel => 'From';

  @override
  String get reportsStatsRangeToLabel => 'To';

  @override
  String get reportsStatsRangeNotSet => 'Not set';

  @override
  String get reportsStatsRangeClearAction => 'Clear range';

  @override
  String reportsStatsReportsInScope(int count) {
    return '$count reports in scope';
  }

  @override
  String reportsStatsRangeAutoCompare(Object latest, Object oldest) {
    return 'Comparing latest ($latest) against oldest ($oldest) in this range.';
  }

  @override
  String get reportsStatsCurrentReportLabel => 'Current report';

  @override
  String get reportsStatsBaselineReportLabel => 'Baseline report';

  @override
  String get reportsStatsDeltaTitle => 'What increased or decreased';

  @override
  String get reportsStatsProductsDeltaLabel => 'Products delta';

  @override
  String get reportsStatsQuantityDeltaLabel => 'Quantity delta';

  @override
  String get reportsStatsCostDeltaLabel => 'Cost delta';

  @override
  String get reportsStatsSaleDeltaLabel => 'Sale delta';

  @override
  String get reportsStatsChangesTitle => 'Products with movement';

  @override
  String get reportsStatsProductsIncreased => 'Products increased';

  @override
  String get reportsStatsProductsDecreased => 'Products decreased';

  @override
  String get reportsStatsProductsUnchanged => 'Products unchanged';

  @override
  String get reportsStatsProductsAdded => 'Products added';

  @override
  String get reportsStatsProductsRemoved => 'Products removed';

  @override
  String get reportsStatsMinimumTitle => 'Minimum stock compliance';

  @override
  String get reportsStatsNoMinimumData =>
      'No products with minimum stock in the current report.';

  @override
  String get reportsSummaryTitle => 'Summary';

  @override
  String get reportsSavedHistoryTitle => 'Saved reports';

  @override
  String get reportsSavedHistoryEmpty => 'No reports saved yet.';

  @override
  String get reportsSavedOpenHint =>
      'Tap a saved report to view it or use the PDF icon to export.';

  @override
  String get reportsSavedDetailTitle => 'Saved report details';

  @override
  String get reportsSavedDetailEmpty =>
      'This report has no valid snapshot data.';

  @override
  String get reportsEmptyMessage => 'No products available for reporting.';

  @override
  String get reportsReadOnlyHint =>
      'Read-only list. You can only delete products.';

  @override
  String get reportsExportTooltip => 'Export PDF';

  @override
  String get reportsExportSuccess => 'Report exported to PDF.';

  @override
  String get reportsDeleteConfirmTitle => 'Delete product from report';

  @override
  String get reportsDeleteConfirmBody =>
      'Are you sure you want to delete this product?';

  @override
  String get reportsPdfTitle => 'Inventory Report';

  @override
  String get reportsGeneratedAtLabel => 'Generated at';

  @override
  String get reportsColumnName => 'Name';

  @override
  String get reportsColumnQuantity => 'Quantity';

  @override
  String get reportsColumnCost => 'Cost';

  @override
  String get reportsColumnSale => 'Sale';

  @override
  String get reportsTotalProductsLabel => 'Total products';

  @override
  String get reportsTotalQuantityLabel => 'Total quantity';

  @override
  String get reportsTotalCostLabel => 'Total cost';

  @override
  String get reportsTotalSaleLabel => 'Total sale';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String greetingNoName(Object greeting) {
    return '$greeting.';
  }

  @override
  String greetingWithName(Object greeting, Object name) {
    return '$greeting, $name. I hope you are doing well.';
  }

  @override
  String get inventorySearchHint => 'Search by product name';

  @override
  String get inventoryEmptyMessage =>
      'No products yet. Add your first product.';

  @override
  String get inventoryNoResultsMessage => 'No products match your search.';

  @override
  String get inventoryDeleteConfirmTitle => 'Delete product';

  @override
  String get inventoryDeleteConfirmBody =>
      'Are you sure you want to delete this product?';

  @override
  String get productCreateTitle => 'New product';

  @override
  String get productEditTitle => 'Edit product';

  @override
  String get productDelete => 'Delete';

  @override
  String get productDeleteConfirmTitle => 'Delete product';

  @override
  String get productDeleteConfirmBody => 'This action cannot be undone.';

  @override
  String get productNameLabel => 'Product name';

  @override
  String get productQuantityLabel => 'Quantity';

  @override
  String get productCostPriceLabel => 'Cost price';

  @override
  String get productSalePriceLabel => 'Sale price';

  @override
  String get productMinimumStockLabel => 'Minimum stock (optional)';

  @override
  String get productSectionBasics => 'Basics';

  @override
  String get productSectionPricing => 'Pricing';

  @override
  String get productSectionImage => 'Image';

  @override
  String get productImageLabel => 'Product image (optional)';

  @override
  String get productImageCamera => 'Camera';

  @override
  String get productImageGallery => 'Gallery';

  @override
  String get productImageRemove => 'Remove image';

  @override
  String get productImageEmpty => 'No image selected.';

  @override
  String get productQuantityPrefix => 'Quantity';

  @override
  String get productCostPrefix => 'Cost';

  @override
  String get productSalePrefix => 'Sale';

  @override
  String get productMinimumPrefix => 'Minimum';

  @override
  String get stockLowLabel => 'Low stock';

  @override
  String get stockNegativeLabel => 'Negative stock';

  @override
  String get stockIncrease => 'Increase stock';

  @override
  String get stockDecrease => 'Decrease stock';

  @override
  String get actionSave => 'Save';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionDelete => 'Delete';

  @override
  String get feedbackProductCreated => 'Product created successfully.';

  @override
  String get feedbackProductUpdated => 'Product updated successfully.';

  @override
  String get feedbackProductDeleted => 'Product deleted successfully.';

  @override
  String get feedbackProfileSaved => 'Profile saved successfully.';

  @override
  String get feedbackLanguageChanged => 'Language updated.';

  @override
  String get feedbackStockAdjusted => 'Stock updated.';

  @override
  String get feedbackStockAdjustedNegative =>
      'Stock updated and now is negative.';

  @override
  String get feedbackFixFormErrors => 'Please correct the form errors.';

  @override
  String get errorGeneric => 'Something went wrong.';

  @override
  String get errorInvalidName => 'Enter a valid product name.';

  @override
  String get errorProductNameTooLong =>
      'Product name cannot exceed 80 characters.';

  @override
  String get errorInvalidQuantity => 'Enter a valid quantity.';

  @override
  String get errorQuantityOutOfRange =>
      'Quantity must be between -999999 and 999999.';

  @override
  String get errorInvalidDecimalPrecision => 'Use up to 3 decimal places.';

  @override
  String get errorInvalidMinimumStock => 'Enter a valid minimum stock.';

  @override
  String get errorInvalidCostPrice => 'Enter a valid cost price.';

  @override
  String get errorInvalidSalePrice => 'Enter a valid sale price.';

  @override
  String get errorImagePickFailed => 'Could not load the image.';

  @override
  String get errorProductNotFound => 'Product not found.';

  @override
  String get errorInventoryLoad => 'Could not load inventory.';

  @override
  String get errorProfileLoad => 'Could not load profile.';

  @override
  String get errorProfileSave => 'Could not save profile.';

  @override
  String get errorProfileNameTooLong => 'Name cannot exceed 80 characters.';

  @override
  String get errorProfileBusinessNameTooLong =>
      'Business name cannot exceed 120 characters.';
}
