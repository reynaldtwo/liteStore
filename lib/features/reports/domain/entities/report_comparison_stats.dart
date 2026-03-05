import 'package:equatable/equatable.dart';

/// Defines the ReportComparisonStats type.
class ReportComparisonStats extends Equatable {
  /// Creates a ReportComparisonStats.
  const ReportComparisonStats({
    required this.totalProductsDelta,
    required this.totalQuantityDelta,
    required this.totalCostDelta,
    required this.totalSaleDelta,
    required this.productsIncreased,
    required this.productsDecreased,
    required this.productsUnchanged,
    required this.productsAdded,
    required this.productsRemoved,
    required this.productsWithMinimum,
    required this.productsBelowMinimum,
  });

  /// Stores total Products Delta.
  final int totalProductsDelta;

  /// Stores total Quantity Delta.
  final double totalQuantityDelta;

  /// Stores total Cost Delta.
  final double totalCostDelta;

  /// Stores total Sale Delta.
  final double totalSaleDelta;

  /// Stores products Increased.
  final int productsIncreased;

  /// Stores products Decreased.
  final int productsDecreased;

  /// Stores products Unchanged.
  final int productsUnchanged;

  /// Stores products Added.
  final int productsAdded;

  /// Stores products Removed.
  final int productsRemoved;

  /// Stores products With Minimum.
  final int productsWithMinimum;

  /// Stores products Below Minimum.
  final int productsBelowMinimum;

  /// Returns minimum Breach Percentage.
  double get minimumBreachPercentage {
    if (productsWithMinimum == 0) return 0;
    return (productsBelowMinimum / productsWithMinimum) * 100;
  }

  @override
  List<Object?> get props => [
    totalProductsDelta,
    totalQuantityDelta,
    totalCostDelta,
    totalSaleDelta,
    productsIncreased,
    productsDecreased,
    productsUnchanged,
    productsAdded,
    productsRemoved,
    productsWithMinimum,
    productsBelowMinimum,
  ];
}
