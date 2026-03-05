import 'package:equatable/equatable.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';

/// Represents ProductFormAction values.
enum ProductFormAction {
  /// created.
  created,

  /// updated.
  updated,

  /// deleted.
  deleted,
}

/// Defines the ProductFormResult type.
class ProductFormResult extends Equatable {
  /// Creates a ProductFormResult.
  const ProductFormResult({
    required this.action,
    required this.productName,
    this.optimisticProduct,
  });

  /// Stores action.
  final ProductFormAction action;

  /// Stores product Name.
  final String productName;

  /// Stores optimistic Product.
  final Product? optimisticProduct;

  @override
  List<Object?> get props => [action, productName, optimisticProduct];
}
