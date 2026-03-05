import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/inventory/domain/errors/inventory_exception.dart';
import 'package:nubiqta/features/inventory/domain/repositories/i_inventory_repository.dart';

part 'inventory_event.dart';
part 'inventory_state.dart';

/// Defines the InventoryBloc type.
class InventoryBloc extends Bloc<InventoryEvent, InventoryState> {
  /// Creates a InventoryBloc.
  InventoryBloc({required IInventoryRepository repository})
    : _repository = repository,
      super(const InventoryState()) {
    on<InventoryRequested>(_onRequested);
    on<InventorySearchChanged>(_onSearchChanged);
    on<InventoryProductDeleted>(_onProductDeleted);
    on<InventoryProductCreatedOptimistic>(_onProductCreatedOptimistic);
    on<InventoryStockAdjusted>(_onStockAdjusted);
    on<InventoryFeedbackCleared>(_onFeedbackCleared);
  }

  final IInventoryRepository _repository;
  int _feedbackNonce = 0;

  Future<void> _onRequested(
    InventoryRequested event,
    Emitter<InventoryState> emit,
  ) async {
    await _load(emit);
  }

  Future<void> _onSearchChanged(
    InventorySearchChanged event,
    Emitter<InventoryState> emit,
  ) async {
    emit(state.copyWith(searchQuery: event.query));
    await _load(emit);
  }

  Future<void> _onProductDeleted(
    InventoryProductDeleted event,
    Emitter<InventoryState> emit,
  ) async {
    try {
      await _repository.delete(event.productId);
      await _load(
        emit,
        uiFeedback: _feedback(
          type: InventoryUiFeedbackType.success,
          code: 'product_deleted',
        ),
      );
    } on InventoryException catch (error) {
      emit(
        state.copyWith(
          uiFeedback: _feedback(
            type: InventoryUiFeedbackType.error,
            code: error.code,
          ),
        ),
      );
    }
  }

  void _onProductCreatedOptimistic(
    InventoryProductCreatedOptimistic event,
    Emitter<InventoryState> emit,
  ) {
    if (!_matchesCurrentQuery(event.product)) {
      return;
    }

    final optimisticItems = [...state.items, event.product]
      ..sort((left, right) {
        return left.name.toLowerCase().compareTo(right.name.toLowerCase());
      });

    emit(
      state.copyWith(
        status: InventoryStatus.success,
        items: optimisticItems,
      ),
    );
  }

  Future<void> _onStockAdjusted(
    InventoryStockAdjusted event,
    Emitter<InventoryState> emit,
  ) async {
    try {
      final quantity = await _repository.adjustStock(
        productId: event.productId,
        delta: event.delta,
      );
      await _load(
        emit,
        uiFeedback: _feedback(
          type: quantity < 0
              ? InventoryUiFeedbackType.warning
              : InventoryUiFeedbackType.success,
          code: quantity < 0 ? 'stock_adjusted_negative' : 'stock_adjusted',
        ),
      );
    } on InventoryException catch (error) {
      emit(
        state.copyWith(
          uiFeedback: _feedback(
            type: InventoryUiFeedbackType.error,
            code: error.code,
          ),
        ),
      );
    }
  }

  void _onFeedbackCleared(
    InventoryFeedbackCleared event,
    Emitter<InventoryState> emit,
  ) {
    emit(state.copyWith(clearFeedback: true));
  }

  Future<void> _load(
    Emitter<InventoryState> emit, {
    InventoryUiFeedback? uiFeedback,
  }) async {
    emit(state.copyWith(status: InventoryStatus.loading, clearFeedback: true));

    try {
      final items = await _repository.list(
        query: _nullIfEmpty(state.searchQuery),
      );
      emit(
        state.copyWith(
          status: InventoryStatus.success,
          items: items,
          uiFeedback: uiFeedback,
        ),
      );
    } on Exception {
      emit(
        state.copyWith(
          status: InventoryStatus.failure,
          uiFeedback: _feedback(
            type: InventoryUiFeedbackType.error,
            code: 'inventory_load_failed',
          ),
        ),
      );
    }
  }

  InventoryUiFeedback _feedback({
    required InventoryUiFeedbackType type,
    required String code,
  }) {
    _feedbackNonce++;
    return InventoryUiFeedback(
      type: type,
      code: code,
      nonce: _feedbackNonce,
    );
  }

  String? _nullIfEmpty(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    return trimmed;
  }

  bool _matchesCurrentQuery(Product product) {
    final query = _nullIfEmpty(state.searchQuery);
    if (query == null) return true;
    return product.name.toLowerCase().contains(query.toLowerCase());
  }
}
