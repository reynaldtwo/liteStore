import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nubiqta/core/db/nubiqta_local_datasource.dart';
import 'package:nubiqta/features/inventory/data/repositories/inventory_repository.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/inventory/domain/errors/inventory_exception.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late NubiqtaLocalDatasource datasource;
  late InventoryRepository repository;
  late Directory tempDir;

  setUp(() async {
    sqfliteFfiInit();
    tempDir = await Directory.systemTemp.createTemp('nubiqta_repo_test');

    datasource = NubiqtaLocalDatasource(
      databaseFactory: databaseFactoryFfi,
      databasePath: tempDir.path,
    );
    repository = InventoryRepository(datasource: datasource);

    await datasource.database;
  });

  tearDown(() async {
    await datasource.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test(
    'adjustStock returns updated quantity and allows negative values',
    () async {
      final productId = await repository.create(
        const ProductDraft(
          name: 'Rice',
          quantity: 1,
          costPrice: 1,
          salePrice: 2,
        ),
      );

      final updatedQuantity = await repository.adjustStock(
        productId: productId,
        delta: -3,
      );

      expect(updatedQuantity, -2);

      final products = await repository.list();
      expect(products, hasLength(1));
      expect(products.first.quantity, -2);
      expect(products.first.isNegativeStock, isTrue);
    },
  );

  test('create and update keep product image path', () async {
    final productId = await repository.create(
      const ProductDraft(
        name: 'Soap',
        quantity: 2,
        costPrice: 3,
        salePrice: 6,
        imagePath: '/tmp/soap_a.jpg',
      ),
    );

    final created = (await repository.list()).singleWhere(
      (item) => item.id == productId,
    );
    expect(created.imagePath, '/tmp/soap_a.jpg');

    await repository.update(
      created.copyWith(imagePath: '/tmp/soap_b.jpg'),
    );

    final updated = (await repository.list()).singleWhere(
      (item) => item.id == productId,
    );
    expect(updated.imagePath, '/tmp/soap_b.jpg');
  });

  test('create rejects invalid minimum stock', () async {
    expect(
      () => repository.create(
        const ProductDraft(
          name: 'Milk',
          quantity: 1,
          costPrice: 2,
          salePrice: 4,
          minimumStock: -1,
        ),
      ),
      throwsA(
        isA<InventoryException>().having(
          (error) => error.code,
          'code',
          'invalid_minimum_stock',
        ),
      ),
    );
  });

  test('create rejects negative cost price', () async {
    expect(
      () => repository.create(
        const ProductDraft(
          name: 'Oil',
          quantity: 1,
          costPrice: -1,
          salePrice: 2,
        ),
      ),
      throwsA(
        isA<InventoryException>().having(
          (error) => error.code,
          'code',
          'invalid_cost_price',
        ),
      ),
    );
  });

  test('create rejects negative sale price', () async {
    expect(
      () => repository.create(
        const ProductDraft(
          name: 'Sugar',
          quantity: 1,
          costPrice: 1,
          salePrice: -2,
        ),
      ),
      throwsA(
        isA<InventoryException>().having(
          (error) => error.code,
          'code',
          'invalid_sale_price',
        ),
      ),
    );
  });

  test('update rejects quantity out of allowed range', () async {
    final productId = await repository.create(
      const ProductDraft(
        name: 'Coffee',
        quantity: 1,
        costPrice: 1,
        salePrice: 3,
      ),
    );

    final products = await repository.list();
    final product = products.firstWhere((item) => item.id == productId);

    expect(
      () => repository.update(product.copyWith(quantity: 1000000)),
      throwsA(
        isA<InventoryException>().having(
          (error) => error.code,
          'code',
          'quantity_out_of_range',
        ),
      ),
    );
  });
}
