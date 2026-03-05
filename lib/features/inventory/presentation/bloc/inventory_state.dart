part of 'inventory_bloc.dart';

/// Represents InventoryStatus values.
enum InventoryStatus {
  /// initial.
  initial,

  /// loading.
  loading,

  /// success.
  success,

  /// failure.
  failure,
}

/// Represents InventoryUiFeedbackType values.
enum InventoryUiFeedbackType {
  /// success.
  success,

  /// warning.
  warning,

  /// error.
  error,
}

/// Defines the InventoryUiFeedback type.
class InventoryUiFeedback extends Equatable {
  /// Creates a InventoryUiFeedback.
  const InventoryUiFeedback({
    required this.type,
    required this.code,
    required this.nonce,
  });

  /// Stores type.
  final InventoryUiFeedbackType type;

  /// Stores code.
  final String code;

  /// Stores nonce.
  final int nonce;

  @override
  List<Object?> get props => [type, code, nonce];
}

/// Defines the InventoryState type.
class InventoryState extends Equatable {
  /// Creates a InventoryState.
  const InventoryState({
    this.status = InventoryStatus.initial,
    this.items = const [],
    this.searchQuery = '',
    this.uiFeedback,
  });

  /// Stores status.
  final InventoryStatus status;

  /// Stores items.
  final List<Product> items;

  /// Stores search Query.
  final String searchQuery;

  /// Stores ui Feedback.
  final InventoryUiFeedback? uiFeedback;

  /// Copy With.
  InventoryState copyWith({
    InventoryStatus? status,
    List<Product>? items,
    String? searchQuery,
    InventoryUiFeedback? uiFeedback,
    bool clearFeedback = false,
  }) {
    return InventoryState(
      status: status ?? this.status,
      items: items ?? this.items,
      searchQuery: searchQuery ?? this.searchQuery,
      uiFeedback: clearFeedback ? null : (uiFeedback ?? this.uiFeedback),
    );
  }

  @override
  List<Object?> get props => [status, items, searchQuery, uiFeedback];
}
