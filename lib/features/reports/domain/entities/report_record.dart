import 'package:equatable/equatable.dart';

/// Defines the ReportRecord type.
class ReportRecord extends Equatable {
  /// Creates a ReportRecord.
  const ReportRecord({
    required this.id,
    required this.generatedAt,
    required this.totalProducts,
    required this.totalQuantity,
    required this.totalCost,
    required this.totalSale,
    required this.productsSnapshot,
  });

  /// Stores id.
  final int id;

  /// Stores generated At.
  final DateTime generatedAt;

  /// Stores total Products.
  final int totalProducts;

  /// Stores total Quantity.
  final double totalQuantity;

  /// Stores total Cost.
  final double totalCost;

  /// Stores total Sale.
  final double totalSale;

  /// Stores products Snapshot.
  final String productsSnapshot;

  @override
  List<Object?> get props => [
    id,
    generatedAt,
    totalProducts,
    totalQuantity,
    totalCost,
    totalSale,
    productsSnapshot,
  ];
}

/// Defines the ReportDraft type.
class ReportDraft extends Equatable {
  /// Creates a ReportDraft.
  const ReportDraft({
    required this.generatedAt,
    required this.totalProducts,
    required this.totalQuantity,
    required this.totalCost,
    required this.totalSale,
    required this.productsSnapshot,
  });

  /// Stores generated At.
  final DateTime generatedAt;

  /// Stores total Products.
  final int totalProducts;

  /// Stores total Quantity.
  final double totalQuantity;

  /// Stores total Cost.
  final double totalCost;

  /// Stores total Sale.
  final double totalSale;

  /// Stores products Snapshot.
  final String productsSnapshot;

  @override
  List<Object?> get props => [
    generatedAt,
    totalProducts,
    totalQuantity,
    totalCost,
    totalSale,
    productsSnapshot,
  ];
}
