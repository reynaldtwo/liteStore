import 'dart:convert';

/// Parsed product row from a saved report snapshot.
class ReportSnapshotItem {
  /// Creates a [ReportSnapshotItem].
  const ReportSnapshotItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.costPrice,
    required this.salePrice,
    this.minimumStock,
  });

  /// Product id at report generation time.
  final int id;

  /// Product name at report generation time.
  final String name;

  /// Product quantity at report generation time.
  final double quantity;

  /// Product cost at report generation time.
  final double costPrice;

  /// Product sale price at report generation time.
  final double salePrice;

  /// Optional minimum stock threshold.
  final double? minimumStock;

  /// Whether quantity is negative.
  bool get isNegativeStock => quantity < 0;

  /// Whether quantity is under minimum threshold.
  bool get isLowStock => minimumStock != null && quantity <= minimumStock!;
}

/// Decodes JSON snapshot payload into a normalized list.
List<ReportSnapshotItem> decodeReportSnapshot(String snapshot) {
  try {
    final decoded = jsonDecode(snapshot);
    if (decoded is! List<dynamic>) return const [];

    final items = <ReportSnapshotItem>[];
    for (final row in decoded) {
      if (row is! Map<dynamic, dynamic>) continue;

      items.add(
        ReportSnapshotItem(
          id: _toInt(row['id']),
          name: _toString(row['name']),
          quantity: _toDouble(row['quantity']),
          costPrice: _toDouble(row['costPrice'] ?? row['cost_price']),
          salePrice: _toDouble(row['salePrice'] ?? row['sale_price']),
          minimumStock: _toNullableDouble(
            row['minimumStock'] ?? row['minimum_stock'],
          ),
        ),
      );
    }

    return items;
  } on FormatException {
    return const [];
  }
}

int _toInt(Object? value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return 0;
}

double _toDouble(Object? value) {
  if (value is double) return value;
  if (value is num) return value.toDouble();
  return 0;
}

double? _toNullableDouble(Object? value) {
  if (value == null) return null;
  return _toDouble(value);
}

String _toString(Object? value) {
  if (value is String) return value.trim();
  return '';
}
