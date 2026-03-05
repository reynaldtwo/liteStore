// dart format off\n// coverage:ignore-file
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @homeInventoryTab.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get homeInventoryTab;

  /// No description provided for @homeReportsTab.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get homeReportsTab;

  /// No description provided for @homeSettingsTab.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get homeSettingsTab;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get onboardingFinish;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Nubiqta'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeBody.
  ///
  /// In en, this message translates to:
  /// **'The smartest way to manage your inventory and supercharge your business. Start now.'**
  String get onboardingWelcomeBody;

  /// No description provided for @onboardingLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get onboardingLanguageLabel;

  /// No description provided for @onboardingOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'Always Available, Offline'**
  String get onboardingOfflineTitle;

  /// No description provided for @onboardingOfflineBody.
  ///
  /// In en, this message translates to:
  /// **'No internet? No problem. Keep working without interruptions anywhere.'**
  String get onboardingOfflineBody;

  /// No description provided for @onboardingInventoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Effortless Inventory'**
  String get onboardingInventoryTitle;

  /// No description provided for @onboardingInventoryBody.
  ///
  /// In en, this message translates to:
  /// **'Track, update, and analyze your stock with a seamless, lightning-fast experience.'**
  String get onboardingInventoryBody;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get languageSpanish;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsBrandTitle.
  ///
  /// In en, this message translates to:
  /// **'Nubiqta'**
  String get settingsBrandTitle;

  /// No description provided for @settingsBrandTag.
  ///
  /// In en, this message translates to:
  /// **'MVP'**
  String get settingsBrandTag;

  /// No description provided for @settingsLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageTitle;

  /// No description provided for @settingsLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Change the app language'**
  String get settingsLanguageSubtitle;

  /// No description provided for @settingsBrandSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Offline inventory and reports'**
  String get settingsBrandSubtitle;

  /// No description provided for @settingsProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get settingsProfileTitle;

  /// No description provided for @settingsProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Edit your basic profile'**
  String get settingsProfileSubtitle;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profilePersonNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get profilePersonNameLabel;

  /// No description provided for @profileBusinessNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Business name (optional)'**
  String get profileBusinessNameLabel;

  /// No description provided for @profileSectionIdentity.
  ///
  /// In en, this message translates to:
  /// **'Identity'**
  String get profileSectionIdentity;

  /// No description provided for @profileHeaderNoName.
  ///
  /// In en, this message translates to:
  /// **'Set your profile to personalize your experience.'**
  String get profileHeaderNoName;

  /// No description provided for @profileHeaderWithName.
  ///
  /// In en, this message translates to:
  /// **'Ready, {name}. Let\'s keep your business under control.'**
  String profileHeaderWithName(Object name);

  /// No description provided for @profileSave.
  ///
  /// In en, this message translates to:
  /// **'Save profile'**
  String get profileSave;

  /// No description provided for @profileNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get profileNameRequired;

  /// No description provided for @inventoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get inventoryTitle;

  /// No description provided for @reportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reportsTitle;

  /// No description provided for @reportsStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get reportsStatsTitle;

  /// No description provided for @reportsStatsOpenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Compare reports'**
  String get reportsStatsOpenTooltip;

  /// No description provided for @reportsStatsNeedTwoReportsMessage.
  ///
  /// In en, this message translates to:
  /// **'You need at least 2 saved reports to compare.'**
  String get reportsStatsNeedTwoReportsMessage;

  /// No description provided for @reportsStatsNeedTwoReportsInRangeMessage.
  ///
  /// In en, this message translates to:
  /// **'You need at least 2 reports inside the selected range.'**
  String get reportsStatsNeedTwoReportsInRangeMessage;

  /// No description provided for @reportsStatsModeCompareLabel.
  ///
  /// In en, this message translates to:
  /// **'Manual compare'**
  String get reportsStatsModeCompareLabel;

  /// No description provided for @reportsStatsModeRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Date range'**
  String get reportsStatsModeRangeLabel;

  /// No description provided for @reportsStatsRangeFromLabel.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get reportsStatsRangeFromLabel;

  /// No description provided for @reportsStatsRangeToLabel.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get reportsStatsRangeToLabel;

  /// No description provided for @reportsStatsRangeNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get reportsStatsRangeNotSet;

  /// No description provided for @reportsStatsRangeClearAction.
  ///
  /// In en, this message translates to:
  /// **'Clear range'**
  String get reportsStatsRangeClearAction;

  /// No description provided for @reportsStatsReportsInScope.
  ///
  /// In en, this message translates to:
  /// **'{count} reports in scope'**
  String reportsStatsReportsInScope(int count);

  /// No description provided for @reportsStatsRangeAutoCompare.
  ///
  /// In en, this message translates to:
  /// **'Comparing latest ({latest}) against oldest ({oldest}) in this range.'**
  String reportsStatsRangeAutoCompare(Object latest, Object oldest);

  /// No description provided for @reportsStatsCurrentReportLabel.
  ///
  /// In en, this message translates to:
  /// **'Current report'**
  String get reportsStatsCurrentReportLabel;

  /// No description provided for @reportsStatsBaselineReportLabel.
  ///
  /// In en, this message translates to:
  /// **'Baseline report'**
  String get reportsStatsBaselineReportLabel;

  /// No description provided for @reportsStatsDeltaTitle.
  ///
  /// In en, this message translates to:
  /// **'What increased or decreased'**
  String get reportsStatsDeltaTitle;

  /// No description provided for @reportsStatsProductsDeltaLabel.
  ///
  /// In en, this message translates to:
  /// **'Products delta'**
  String get reportsStatsProductsDeltaLabel;

  /// No description provided for @reportsStatsQuantityDeltaLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity delta'**
  String get reportsStatsQuantityDeltaLabel;

  /// No description provided for @reportsStatsCostDeltaLabel.
  ///
  /// In en, this message translates to:
  /// **'Cost delta'**
  String get reportsStatsCostDeltaLabel;

  /// No description provided for @reportsStatsSaleDeltaLabel.
  ///
  /// In en, this message translates to:
  /// **'Sale delta'**
  String get reportsStatsSaleDeltaLabel;

  /// No description provided for @reportsStatsChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Products with movement'**
  String get reportsStatsChangesTitle;

  /// No description provided for @reportsStatsProductsIncreased.
  ///
  /// In en, this message translates to:
  /// **'Products increased'**
  String get reportsStatsProductsIncreased;

  /// No description provided for @reportsStatsProductsDecreased.
  ///
  /// In en, this message translates to:
  /// **'Products decreased'**
  String get reportsStatsProductsDecreased;

  /// No description provided for @reportsStatsProductsUnchanged.
  ///
  /// In en, this message translates to:
  /// **'Products unchanged'**
  String get reportsStatsProductsUnchanged;

  /// No description provided for @reportsStatsProductsAdded.
  ///
  /// In en, this message translates to:
  /// **'Products added'**
  String get reportsStatsProductsAdded;

  /// No description provided for @reportsStatsProductsRemoved.
  ///
  /// In en, this message translates to:
  /// **'Products removed'**
  String get reportsStatsProductsRemoved;

  /// No description provided for @reportsStatsMinimumTitle.
  ///
  /// In en, this message translates to:
  /// **'Minimum stock compliance'**
  String get reportsStatsMinimumTitle;

  /// No description provided for @reportsStatsNoMinimumData.
  ///
  /// In en, this message translates to:
  /// **'No products with minimum stock in the current report.'**
  String get reportsStatsNoMinimumData;

  /// No description provided for @reportsSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get reportsSummaryTitle;

  /// No description provided for @reportsSavedHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved reports'**
  String get reportsSavedHistoryTitle;

  /// No description provided for @reportsSavedHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No reports saved yet.'**
  String get reportsSavedHistoryEmpty;

  /// No description provided for @reportsSavedOpenHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a saved report to view it or use the PDF icon to export.'**
  String get reportsSavedOpenHint;

  /// No description provided for @reportsSavedDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved report details'**
  String get reportsSavedDetailTitle;

  /// No description provided for @reportsSavedDetailEmpty.
  ///
  /// In en, this message translates to:
  /// **'This report has no valid snapshot data.'**
  String get reportsSavedDetailEmpty;

  /// No description provided for @reportsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'No products available for reporting.'**
  String get reportsEmptyMessage;

  /// No description provided for @reportsReadOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'Read-only list. You can only delete products.'**
  String get reportsReadOnlyHint;

  /// No description provided for @reportsExportTooltip.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get reportsExportTooltip;

  /// No description provided for @reportsExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Report exported to PDF.'**
  String get reportsExportSuccess;

  /// No description provided for @reportsDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete product from report'**
  String get reportsDeleteConfirmTitle;

  /// No description provided for @reportsDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this product?'**
  String get reportsDeleteConfirmBody;

  /// No description provided for @reportsPdfTitle.
  ///
  /// In en, this message translates to:
  /// **'Inventory Report'**
  String get reportsPdfTitle;

  /// No description provided for @reportsGeneratedAtLabel.
  ///
  /// In en, this message translates to:
  /// **'Generated at'**
  String get reportsGeneratedAtLabel;

  /// No description provided for @reportsColumnName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get reportsColumnName;

  /// No description provided for @reportsColumnQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get reportsColumnQuantity;

  /// No description provided for @reportsColumnCost.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get reportsColumnCost;

  /// No description provided for @reportsColumnSale.
  ///
  /// In en, this message translates to:
  /// **'Sale'**
  String get reportsColumnSale;

  /// No description provided for @reportsTotalProductsLabel.
  ///
  /// In en, this message translates to:
  /// **'Total products'**
  String get reportsTotalProductsLabel;

  /// No description provided for @reportsTotalQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Total quantity'**
  String get reportsTotalQuantityLabel;

  /// No description provided for @reportsTotalCostLabel.
  ///
  /// In en, this message translates to:
  /// **'Total cost'**
  String get reportsTotalCostLabel;

  /// No description provided for @reportsTotalSaleLabel.
  ///
  /// In en, this message translates to:
  /// **'Total sale'**
  String get reportsTotalSaleLabel;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @greetingNoName.
  ///
  /// In en, this message translates to:
  /// **'{greeting}.'**
  String greetingNoName(Object greeting);

  /// No description provided for @greetingWithName.
  ///
  /// In en, this message translates to:
  /// **'{greeting}, {name}. I hope you are doing well.'**
  String greetingWithName(Object greeting, Object name);

  /// No description provided for @inventorySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by product name'**
  String get inventorySearchHint;

  /// No description provided for @inventoryEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'No products yet. Add your first product.'**
  String get inventoryEmptyMessage;

  /// No description provided for @inventoryNoResultsMessage.
  ///
  /// In en, this message translates to:
  /// **'No products match your search.'**
  String get inventoryNoResultsMessage;

  /// No description provided for @inventoryDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete product'**
  String get inventoryDeleteConfirmTitle;

  /// No description provided for @inventoryDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this product?'**
  String get inventoryDeleteConfirmBody;

  /// No description provided for @productCreateTitle.
  ///
  /// In en, this message translates to:
  /// **'New product'**
  String get productCreateTitle;

  /// No description provided for @productEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit product'**
  String get productEditTitle;

  /// No description provided for @productDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get productDelete;

  /// No description provided for @productDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete product'**
  String get productDeleteConfirmTitle;

  /// No description provided for @productDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get productDeleteConfirmBody;

  /// No description provided for @productNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Product name'**
  String get productNameLabel;

  /// No description provided for @productQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get productQuantityLabel;

  /// No description provided for @productCostPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Cost price'**
  String get productCostPriceLabel;

  /// No description provided for @productSalePriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Sale price'**
  String get productSalePriceLabel;

  /// No description provided for @productMinimumStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Minimum stock (optional)'**
  String get productMinimumStockLabel;

  /// No description provided for @productSectionBasics.
  ///
  /// In en, this message translates to:
  /// **'Basics'**
  String get productSectionBasics;

  /// No description provided for @productSectionPricing.
  ///
  /// In en, this message translates to:
  /// **'Pricing'**
  String get productSectionPricing;

  /// No description provided for @productSectionImage.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get productSectionImage;

  /// No description provided for @productImageLabel.
  ///
  /// In en, this message translates to:
  /// **'Product image (optional)'**
  String get productImageLabel;

  /// No description provided for @productImageCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get productImageCamera;

  /// No description provided for @productImageGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get productImageGallery;

  /// No description provided for @productImageRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove image'**
  String get productImageRemove;

  /// No description provided for @productImageEmpty.
  ///
  /// In en, this message translates to:
  /// **'No image selected.'**
  String get productImageEmpty;

  /// No description provided for @productQuantityPrefix.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get productQuantityPrefix;

  /// No description provided for @productCostPrefix.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get productCostPrefix;

  /// No description provided for @productSalePrefix.
  ///
  /// In en, this message translates to:
  /// **'Sale'**
  String get productSalePrefix;

  /// No description provided for @productMinimumPrefix.
  ///
  /// In en, this message translates to:
  /// **'Minimum'**
  String get productMinimumPrefix;

  /// No description provided for @stockLowLabel.
  ///
  /// In en, this message translates to:
  /// **'Low stock'**
  String get stockLowLabel;

  /// No description provided for @stockNegativeLabel.
  ///
  /// In en, this message translates to:
  /// **'Negative stock'**
  String get stockNegativeLabel;

  /// No description provided for @stockIncrease.
  ///
  /// In en, this message translates to:
  /// **'Increase stock'**
  String get stockIncrease;

  /// No description provided for @stockDecrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease stock'**
  String get stockDecrease;

  /// No description provided for @actionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @feedbackProductCreated.
  ///
  /// In en, this message translates to:
  /// **'Product created successfully.'**
  String get feedbackProductCreated;

  /// No description provided for @feedbackProductUpdated.
  ///
  /// In en, this message translates to:
  /// **'Product updated successfully.'**
  String get feedbackProductUpdated;

  /// No description provided for @feedbackProductDeleted.
  ///
  /// In en, this message translates to:
  /// **'Product deleted successfully.'**
  String get feedbackProductDeleted;

  /// No description provided for @feedbackProfileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved successfully.'**
  String get feedbackProfileSaved;

  /// No description provided for @feedbackLanguageChanged.
  ///
  /// In en, this message translates to:
  /// **'Language updated.'**
  String get feedbackLanguageChanged;

  /// No description provided for @feedbackStockAdjusted.
  ///
  /// In en, this message translates to:
  /// **'Stock updated.'**
  String get feedbackStockAdjusted;

  /// No description provided for @feedbackStockAdjustedNegative.
  ///
  /// In en, this message translates to:
  /// **'Stock updated and now is negative.'**
  String get feedbackStockAdjustedNegative;

  /// No description provided for @feedbackFixFormErrors.
  ///
  /// In en, this message translates to:
  /// **'Please correct the form errors.'**
  String get feedbackFixFormErrors;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get errorGeneric;

  /// No description provided for @errorInvalidName.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid product name.'**
  String get errorInvalidName;

  /// No description provided for @errorProductNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Product name cannot exceed 80 characters.'**
  String get errorProductNameTooLong;

  /// No description provided for @errorInvalidQuantity.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid quantity.'**
  String get errorInvalidQuantity;

  /// No description provided for @errorQuantityOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Quantity must be between -999999 and 999999.'**
  String get errorQuantityOutOfRange;

  /// No description provided for @errorInvalidDecimalPrecision.
  ///
  /// In en, this message translates to:
  /// **'Use up to 3 decimal places.'**
  String get errorInvalidDecimalPrecision;

  /// No description provided for @errorInvalidMinimumStock.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid minimum stock.'**
  String get errorInvalidMinimumStock;

  /// No description provided for @errorInvalidCostPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid cost price.'**
  String get errorInvalidCostPrice;

  /// No description provided for @errorInvalidSalePrice.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid sale price.'**
  String get errorInvalidSalePrice;

  /// No description provided for @errorImagePickFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the image.'**
  String get errorImagePickFailed;

  /// No description provided for @errorProductNotFound.
  ///
  /// In en, this message translates to:
  /// **'Product not found.'**
  String get errorProductNotFound;

  /// No description provided for @errorInventoryLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load inventory.'**
  String get errorInventoryLoad;

  /// No description provided for @errorProfileLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load profile.'**
  String get errorProfileLoad;

  /// No description provided for @errorProfileSave.
  ///
  /// In en, this message translates to:
  /// **'Could not save profile.'**
  String get errorProfileSave;

  /// No description provided for @errorProfileNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Name cannot exceed 80 characters.'**
  String get errorProfileNameTooLong;

  /// No description provided for @errorProfileBusinessNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Business name cannot exceed 120 characters.'**
  String get errorProfileBusinessNameTooLong;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
