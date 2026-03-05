import 'package:flutter/widgets.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Defines the ProductFormValidator type.
class ProductFormValidator {
  /// Stores max Name Length.
  static const int maxNameLength = 80;

  /// Stores min Quantity.
  static const double minQuantity = -999999;

  /// Stores max Quantity.
  static const double maxQuantity = 999999;

  /// Validate Name.
  static String? validateName(BuildContext context, String? value) {
    final l10n = context.l10n;
    final text = value?.trim() ?? '';

    if (text.isEmpty) return l10n.errorInvalidName;
    if (text.length > maxNameLength) return l10n.errorProductNameTooLong;

    return null;
  }

  /// Validate Quantity.
  static String? validateQuantity(BuildContext context, String? value) {
    final l10n = context.l10n;
    final text = value?.trim() ?? '';

    if (text.isEmpty) return l10n.errorInvalidQuantity;
    if (!_hasValidPrecision(text)) return l10n.errorInvalidDecimalPrecision;

    final parsed = double.tryParse(text);
    if (parsed == null) return l10n.errorInvalidQuantity;

    if (parsed < minQuantity || parsed > maxQuantity) {
      return l10n.errorQuantityOutOfRange;
    }

    return null;
  }

  /// Validate Minimum Stock.
  static String? validateMinimumStock(BuildContext context, String? value) {
    final l10n = context.l10n;
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;

    if (!_hasValidPrecision(text)) return l10n.errorInvalidDecimalPrecision;

    final parsed = double.tryParse(text);
    if (parsed == null || parsed < 0 || parsed > maxQuantity) {
      return l10n.errorInvalidMinimumStock;
    }

    return null;
  }

  /// Validate Cost Price.
  static String? validateCostPrice(BuildContext context, String? value) {
    final l10n = context.l10n;
    final text = value?.trim() ?? '';

    if (text.isEmpty) return l10n.errorInvalidCostPrice;
    if (!_hasValidPrecision(text)) return l10n.errorInvalidDecimalPrecision;

    final parsed = double.tryParse(text);
    if (parsed == null || parsed < 0 || parsed > maxQuantity) {
      return l10n.errorInvalidCostPrice;
    }

    return null;
  }

  /// Validate Sale Price.
  static String? validateSalePrice(BuildContext context, String? value) {
    final l10n = context.l10n;
    final text = value?.trim() ?? '';

    if (text.isEmpty) return l10n.errorInvalidSalePrice;
    if (!_hasValidPrecision(text)) return l10n.errorInvalidDecimalPrecision;

    final parsed = double.tryParse(text);
    if (parsed == null || parsed < 0 || parsed > maxQuantity) {
      return l10n.errorInvalidSalePrice;
    }

    return null;
  }

  /// Parse Required Quantity.
  static double parseRequiredQuantity(String value) {
    return _normalizeQuantity(double.parse(value.trim()));
  }

  /// Parse Optional Minimum Stock.
  static double? parseOptionalMinimumStock(String value) {
    final text = value.trim();
    if (text.isEmpty) return null;
    return _normalizeQuantity(double.parse(text));
  }

  /// Parse Required Cost Price.
  static double parseRequiredCostPrice(String value) {
    return _normalizeQuantity(double.parse(value.trim()));
  }

  /// Parse Required Sale Price.
  static double parseRequiredSalePrice(String value) {
    return _normalizeQuantity(double.parse(value.trim()));
  }

  static bool _hasValidPrecision(String text) {
    final parts = text.trim().split('.');
    if (parts.length == 1) return true;
    if (parts.length != 2) return false;
    return parts[1].length <= 3;
  }

  static double _normalizeQuantity(double value) {
    return double.parse(value.toStringAsFixed(3));
  }
}
