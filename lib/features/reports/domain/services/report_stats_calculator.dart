import 'dart:convert';

import 'package:nubiqta/features/reports/domain/entities/report_comparison_stats.dart';
import 'package:nubiqta/features/reports/domain/entities/report_record.dart';
import 'package:nubiqta/features/reports/domain/entities/report_snapshot_product.dart';

/// Compares two reports and computes high-level statistics.
class ReportStatsCalculator {
  /// Creates a ReportStatsCalculator.
  const ReportStatsCalculator();

  /// Compare.
  ReportComparisonStats compare({
    required ReportRecord current,
    required ReportRecord baseline,
  }) {
    final currentProducts = _parseSnapshot(current.productsSnapshot);
    final baselineProducts = _parseSnapshot(baseline.productsSnapshot);

    final currentById = {
      for (final product in currentProducts) product.id: product,
    };
    final baselineById = {
      for (final product in baselineProducts) product.id: product,
    };

    var productsIncreased = 0;
    var productsDecreased = 0;
    var productsUnchanged = 0;
    var productsAdded = 0;
    var productsRemoved = 0;

    final productIds = <int>{...currentById.keys, ...baselineById.keys};

    for (final id in productIds) {
      final currentProduct = currentById[id];
      final baselineProduct = baselineById[id];

      if (currentProduct != null && baselineProduct != null) {
        final delta = currentProduct.quantity - baselineProduct.quantity;
        if (delta > 0) {
          productsIncreased++;
        } else if (delta < 0) {
          productsDecreased++;
        } else {
          productsUnchanged++;
        }
        continue;
      }

      if (currentProduct != null) {
        productsAdded++;
      } else {
        productsRemoved++;
      }
    }

    final productsWithMinimum = currentProducts
        .where((product) => product.minimumStock != null)
        .length;
    final productsBelowMinimum = currentProducts
        .where(
          (product) =>
              product.minimumStock != null &&
              product.quantity <= product.minimumStock!,
        )
        .length;

    return ReportComparisonStats(
      totalProductsDelta: current.totalProducts - baseline.totalProducts,
      totalQuantityDelta: _normalize(
        current.totalQuantity - baseline.totalQuantity,
      ),
      totalCostDelta: _normalize(current.totalCost - baseline.totalCost),
      totalSaleDelta: _normalize(current.totalSale - baseline.totalSale),
      productsIncreased: productsIncreased,
      productsDecreased: productsDecreased,
      productsUnchanged: productsUnchanged,
      productsAdded: productsAdded,
      productsRemoved: productsRemoved,
      productsWithMinimum: productsWithMinimum,
      productsBelowMinimum: productsBelowMinimum,
    );
  }

  List<ReportSnapshotProduct> _parseSnapshot(String snapshot) {
    try {
      final decoded = jsonDecode(snapshot);
      if (decoded is! List<dynamic>) return const [];

      final products = <ReportSnapshotProduct>[];
      for (final row in decoded) {
        if (row is! Map<dynamic, dynamic>) continue;
        products.add(_fromJson(row));
      }
      return products;
    } on FormatException {
      return const [];
    }
  }

  ReportSnapshotProduct _fromJson(Map<dynamic, dynamic> json) {
    return ReportSnapshotProduct(
      id: _toInt(json['id']),
      name: (json['name'] as String?)?.trim() ?? '',
      quantity: _toDouble(json['quantity']),
      minimumStock: _toNullableDouble(json['minimumStock']),
    );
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

  double _normalize(double value) {
    return double.parse(value.toStringAsFixed(3));
  }
}
