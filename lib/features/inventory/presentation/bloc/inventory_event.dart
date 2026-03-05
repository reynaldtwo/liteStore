part of 'inventory_bloc.dart';

/// Documents this public API member.
sealed class InventoryEvent extends Equatable {
  const InventoryEvent();

  @override
  List<Object?> get props => [];
}

/// Defines the InventoryRequested type.
class InventoryRequested extends InventoryEvent {
  /// Creates a InventoryRequested.
  const InventoryRequested();
}

/// Defines the InventorySearchChanged type.
class InventorySearchChanged extends InventoryEvent {
  /// Creates a InventorySearchChanged.
  const InventorySearchChanged(this.query);

  /// Stores query.
  final String query;

  @override
  List<Object?> get props => [query];
}

/// Defines the InventoryProductDeleted type.
class InventoryProductDeleted extends InventoryEvent {
  /// Creates a InventoryProductDeleted.
  const InventoryProductDeleted(this.productId);

  /// Stores product Id.
  final int productId;

  @override
  List<Object?> get props => [productId];
}

/// Defines the InventoryProductCreatedOptimistic type.
class InventoryProductCreatedOptimistic extends InventoryEvent {
  /// Creates a InventoryProductCreatedOptimistic.
  const InventoryProductCreatedOptimistic(this.product);

  /// Stores product.
  final Product product;

  @override
  List<Object?> get props => [product];
}

/// Defines the InventoryStockAdjusted type.
class InventoryStockAdjusted extends InventoryEvent {
  /// Creates a InventoryStockAdjusted.
  const InventoryStockAdjusted({
    required this.productId,
    required this.delta,
  });

  /// Stores product Id.
  final int productId;

  /// Stores delta.
  final double delta;

  @override
  List<Object?> get props => [productId, delta];
}

/// Defines the InventoryFeedbackCleared type.
class InventoryFeedbackCleared extends InventoryEvent {
  /// Creates a InventoryFeedbackCleared.
  const InventoryFeedbackCleared();
}
