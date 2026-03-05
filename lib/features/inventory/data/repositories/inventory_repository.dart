import 'package:nubiqta/core/db/nubiqta_local_datasource.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/inventory/domain/errors/inventory_exception.dart';
import 'package:nubiqta/features/inventory/domain/repositories/i_inventory_repository.dart';

/// Defines the InventoryRepository type.
class InventoryRepository implements IInventoryRepository {
  /// Creates a InventoryRepository.
  InventoryRepository({required NubiqtaLocalDatasource datasource})
    : _datasource = datasource;

  static const _maxNameLength = 80;
  static const _minQuantity = -999999;
  static const _maxQuantity = 999999;

  final NubiqtaLocalDatasource _datasource;

  @override
  Future<int> create(ProductDraft draft) async {
    final name = draft.name.trim();
    if (name.isEmpty) throw InventoryException('invalid_name');
    if (name.length > _maxNameLength) {
      throw InventoryException('product_name_too_long');
    }

    final quantity = _normalizeQuantity(draft.quantity);
    if (!_isInQuantityRange(quantity)) {
      throw InventoryException('quantity_out_of_range');
    }

    final minimumStock = _normalizeNullableQuantity(draft.minimumStock);
    if (minimumStock != null && !_isValidMinimumStock(minimumStock)) {
      throw InventoryException('invalid_minimum_stock');
    }
    final costPrice = _normalizeQuantity(draft.costPrice);
    if (!_isValidPrice(costPrice)) {
      throw InventoryException('invalid_cost_price');
    }
    final salePrice = _normalizeQuantity(draft.salePrice);
    if (!_isValidPrice(salePrice)) {
      throw InventoryException('invalid_sale_price');
    }
    final imagePath = _normalizeImagePath(draft.imagePath);

    final now = DateTime.now().millisecondsSinceEpoch;
    return _datasource.insertProduct({
      'name': name,
      'quantity': quantity,
      'minimum_stock': minimumStock,
      'cost_price': costPrice,
      'sale_price': salePrice,
      'image_path': imagePath,
      'created_at': now,
      'updated_at': now,
    });
  }

  @override
  Future<void> delete(int productId) async {
    await _datasource.deleteProduct(productId);
  }

  @override
  Future<List<Product>> list({String? query}) async {
    final rows = await _datasource.getProducts(query: query);
    return rows.map(_fromMap).toList();
  }

  @override
  Future<void> update(Product product) async {
    final name = product.name.trim();
    if (name.isEmpty) throw InventoryException('invalid_name');
    if (name.length > _maxNameLength) {
      throw InventoryException('product_name_too_long');
    }

    final quantity = _normalizeQuantity(product.quantity);
    if (!_isInQuantityRange(quantity)) {
      throw InventoryException('quantity_out_of_range');
    }

    final minimumStock = _normalizeNullableQuantity(product.minimumStock);
    if (minimumStock != null && !_isValidMinimumStock(minimumStock)) {
      throw InventoryException('invalid_minimum_stock');
    }
    final costPrice = _normalizeQuantity(product.costPrice);
    if (!_isValidPrice(costPrice)) {
      throw InventoryException('invalid_cost_price');
    }
    final salePrice = _normalizeQuantity(product.salePrice);
    if (!_isValidPrice(salePrice)) {
      throw InventoryException('invalid_sale_price');
    }
    final imagePath = _normalizeImagePath(product.imagePath);

    await _datasource.updateProduct(product.id, {
      'name': name,
      'quantity': quantity,
      'minimum_stock': minimumStock,
      'cost_price': costPrice,
      'sale_price': salePrice,
      'image_path': imagePath,
      'updated_at': DateTime.now().millisecondsSinceEpoch,
    });
  }

  @override
  Future<double> adjustStock({
    required int productId,
    required double delta,
  }) async {
    final db = await _datasource.database;
    return db.transaction<double>((txn) async {
      final rows = await txn.query(
        'products',
        where: 'id = ?',
        whereArgs: [productId],
        limit: 1,
      );

      if (rows.isEmpty) {
        throw InventoryException('product_not_found');
      }

      final row = rows.first;
      final currentQuantity = _requiredValue<num>(row, 'quantity').toDouble();
      final updatedQuantity = _normalizeQuantity(currentQuantity + delta);

      if (!_isInQuantityRange(updatedQuantity)) {
        throw InventoryException('quantity_out_of_range');
      }

      await txn.update(
        'products',
        {
          'quantity': updatedQuantity,
          'updated_at': DateTime.now().millisecondsSinceEpoch,
        },
        where: 'id = ?',
        whereArgs: [productId],
      );

      return updatedQuantity;
    });
  }

  Product _fromMap(Map<String, Object?> map) {
    return Product(
      id: _requiredValue<int>(map, 'id'),
      name: _requiredValue<String>(map, 'name'),
      quantity: _requiredValue<num>(map, 'quantity').toDouble(),
      minimumStock: (map['minimum_stock'] as num?)?.toDouble(),
      costPrice: _requiredValue<num>(map, 'cost_price').toDouble(),
      salePrice: _requiredValue<num>(map, 'sale_price').toDouble(),
      imagePath: (map['image_path'] as String?)?.trim(),
      createdAt: DateTime.fromMillisecondsSinceEpoch(
        _requiredValue<int>(map, 'created_at'),
      ),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(
        _requiredValue<int>(map, 'updated_at'),
      ),
    );
  }

  double _normalizeQuantity(double value) {
    return double.parse(value.toStringAsFixed(3));
  }

  double? _normalizeNullableQuantity(double? value) {
    if (value == null) return null;
    return _normalizeQuantity(value);
  }

  String? _normalizeImagePath(String? path) {
    final trimmed = path?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }

  T _requiredValue<T>(Map<String, Object?> map, String key) {
    final value = map[key];
    if (value is T) return value;
    throw StateError('Missing or invalid "$key" in product row.');
  }

  bool _isInQuantityRange(double value) {
    return value >= _minQuantity && value <= _maxQuantity;
  }

  bool _isValidMinimumStock(double value) {
    return value >= 0 && value <= _maxQuantity;
  }

  bool _isValidPrice(double value) {
    return value >= 0 && value <= _maxQuantity;
  }
}
