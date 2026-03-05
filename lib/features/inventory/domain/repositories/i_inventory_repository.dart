import 'package:nubiqta/features/inventory/domain/entities/product.dart';

/// Defines the IInventoryRepository type.
abstract class IInventoryRepository {
  /// List.
  Future<List<Product>> list({String? query});

  /// Create.
  Future<int> create(ProductDraft draft);

  /// Update.
  Future<void> update(Product product);

  /// Delete.
  Future<void> delete(int productId);

  /// Adjust Stock.
  Future<double> adjustStock({required int productId, required double delta});
}
