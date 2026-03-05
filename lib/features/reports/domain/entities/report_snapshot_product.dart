import 'package:equatable/equatable.dart';

/// Defines the ReportSnapshotProduct type.
class ReportSnapshotProduct extends Equatable {
  /// Creates a ReportSnapshotProduct.
  const ReportSnapshotProduct({
    required this.id,
    required this.name,
    required this.quantity,
    this.minimumStock,
  });

  /// Stores id.
  final int id;

  /// Stores name.
  final String name;

  /// Stores quantity.
  final double quantity;

  /// Stores minimum Stock.
  final double? minimumStock;

  @override
  List<Object?> get props => [id, name, quantity, minimumStock];
}
