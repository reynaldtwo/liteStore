import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/inventory/domain/errors/inventory_exception.dart';
import 'package:nubiqta/features/inventory/domain/repositories/i_inventory_repository.dart';
import 'package:nubiqta/features/inventory/presentation/bloc/inventory_bloc.dart';

class _MockInventoryRepository extends Mock implements IInventoryRepository {}

void main() {
  late IInventoryRepository repository;

  setUp(() {
    repository = _MockInventoryRepository();
  });

  group('InventoryBloc', () {
    final sampleProduct = Product(
      id: 1,
      name: 'Sugar',
      quantity: 3,
      minimumStock: 1,
      costPrice: 2,
      salePrice: 4,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

    blocTest<InventoryBloc, InventoryState>(
      'loads inventory successfully',
      build: () {
        when(
          () => repository.list(query: any(named: 'query')),
        ).thenAnswer((_) async => [sampleProduct]);

        return InventoryBloc(repository: repository);
      },
      act: (bloc) => bloc.add(const InventoryRequested()),
      expect: () => [
        const InventoryState(status: InventoryStatus.loading),
        InventoryState(
          status: InventoryStatus.success,
          items: [sampleProduct],
        ),
      ],
    );

    blocTest<InventoryBloc, InventoryState>(
      'emits warning feedback when stock becomes negative',
      build: () {
        when(
          () => repository.adjustStock(productId: 1, delta: -1),
        ).thenAnswer((_) async => -1);
        when(
          () => repository.list(query: any(named: 'query')),
        ).thenAnswer(
          (_) async => [
            sampleProduct.copyWith(quantity: -1),
          ],
        );

        return InventoryBloc(repository: repository);
      },
      act: (bloc) {
        bloc.add(const InventoryStockAdjusted(productId: 1, delta: -1));
      },
      expect: () => [
        const InventoryState(status: InventoryStatus.loading),
        InventoryState(
          status: InventoryStatus.success,
          items: [sampleProduct.copyWith(quantity: -1)],
          uiFeedback: const InventoryUiFeedback(
            type: InventoryUiFeedbackType.warning,
            code: 'stock_adjusted_negative',
            nonce: 1,
          ),
        ),
      ],
    );

    blocTest<InventoryBloc, InventoryState>(
      'adds product immediately on optimistic create event',
      build: () => InventoryBloc(repository: repository),
      seed: () => InventoryState(
        status: InventoryStatus.success,
        items: [sampleProduct],
      ),
      act: (bloc) {
        bloc.add(
          InventoryProductCreatedOptimistic(
            Product(
              id: 2,
              name: 'Apple',
              quantity: 5,
              minimumStock: null,
              costPrice: 1,
              salePrice: 2,
              createdAt: DateTime(2026),
              updatedAt: DateTime(2026),
            ),
          ),
        );
      },
      expect: () => [
        InventoryState(
          status: InventoryStatus.success,
          items: [
            Product(
              id: 2,
              name: 'Apple',
              quantity: 5,
              minimumStock: null,
              costPrice: 1,
              salePrice: 2,
              createdAt: DateTime(2026),
              updatedAt: DateTime(2026),
            ),
            sampleProduct,
          ],
        ),
      ],
    );

    blocTest<InventoryBloc, InventoryState>(
      'emits error feedback when adjustStock throws',
      build: () {
        when(
          () => repository.adjustStock(productId: 1, delta: 1),
        ).thenThrow(InventoryException('product_not_found'));

        return InventoryBloc(repository: repository);
      },
      act: (bloc) {
        bloc.add(const InventoryStockAdjusted(productId: 1, delta: 1));
      },
      expect: () => const [
        InventoryState(
          uiFeedback: InventoryUiFeedback(
            type: InventoryUiFeedbackType.error,
            code: 'product_not_found',
            nonce: 1,
          ),
        ),
      ],
    );
  });
}
