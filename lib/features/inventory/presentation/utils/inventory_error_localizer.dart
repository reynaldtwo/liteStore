import 'package:flutter/widgets.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Inventory Feedback Message.
String inventoryFeedbackMessage(BuildContext context, String? code) {
  final l10n = context.l10n;

  return switch (code) {
    'product_created' => l10n.feedbackProductCreated,
    'product_updated' => l10n.feedbackProductUpdated,
    'product_deleted' => l10n.feedbackProductDeleted,
    'stock_adjusted' => l10n.feedbackStockAdjusted,
    'stock_adjusted_negative' => l10n.feedbackStockAdjustedNegative,
    'invalid_name' => l10n.errorInvalidName,
    'product_name_too_long' => l10n.errorProductNameTooLong,
    'invalid_quantity' => l10n.errorInvalidQuantity,
    'quantity_out_of_range' => l10n.errorQuantityOutOfRange,
    'invalid_minimum_stock' => l10n.errorInvalidMinimumStock,
    'invalid_cost_price' => l10n.errorInvalidCostPrice,
    'invalid_sale_price' => l10n.errorInvalidSalePrice,
    'product_not_found' => l10n.errorProductNotFound,
    'inventory_load_failed' => l10n.errorInventoryLoad,
    _ => l10n.errorGeneric,
  };
}
