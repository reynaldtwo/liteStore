import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nubiqta/core/db/nubiqta_local_datasource.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late NubiqtaLocalDatasource datasource;
  late Directory tempDir;

  setUp(() async {
    sqfliteFfiInit();
    tempDir = await Directory.systemTemp.createTemp('nubiqta_test');
    datasource = NubiqtaLocalDatasource(
      databaseFactory: databaseFactoryFfi,
      databasePath: tempDir.path,
    );
    await datasource.database;
  });

  tearDown(() async {
    await datasource.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('creates schema and stores products', () async {
    final now = DateTime.now().millisecondsSinceEpoch;

    await datasource.insertProduct({
      'name': 'Rice',
      'quantity': 10.5,
      'minimum_stock': 2,
      'cost_price': 4.25,
      'sale_price': 7.5,
      'created_at': now,
      'updated_at': now,
    });

    final products = await datasource.getProducts();
    expect(products, hasLength(1));
    expect(products.first['name'], 'Rice');
    expect(products.first['cost_price'], 4.25);
    expect(products.first['sale_price'], 7.5);
  });

  test('stores and returns user profile', () async {
    await datasource.saveUserProfile(
      personName: 'Ana',
      businessName: 'Tienda Ana',
    );

    final profile = await datasource.getUserProfile();

    expect(profile, isNotNull);
    expect(profile?['person_name'], 'Ana');
    expect(profile?['business_name'], 'Tienda Ana');
  });

  test('stores generated reports', () async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await datasource.insertReport({
      'generated_at': now,
      'total_products': 3,
      'total_quantity': 24,
      'total_cost': 10.5,
      'total_sale': 18.7,
      'products_snapshot': '[{"id":1,"name":"Rice"}]',
    });

    final reports = await datasource.getReports();
    expect(reports, hasLength(1));
    expect(reports.first['total_products'], 3);
  });

  test('uses final schema with reports and pricing columns', () async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await datasource.insertProduct({
      'name': 'Negative product',
      'quantity': -2,
      'minimum_stock': 0,
      'cost_price': 3,
      'sale_price': 5,
      'image_path': '/tmp/negative.jpg',
      'created_at': now,
      'updated_at': now,
    });
    await datasource.insertReport({
      'generated_at': now,
      'total_products': 1,
      'total_quantity': -2,
      'total_cost': 3,
      'total_sale': 5,
      'products_snapshot': '[{"id":1,"name":"Negative product"}]',
    });

    final products = await datasource.getProducts();
    final negative = products.firstWhere(
      (item) => item['name'] == 'Negative product',
    );
    expect(negative['quantity'], -2);
    expect(negative['cost_price'], 3.0);
    expect(negative['sale_price'], 5.0);
    expect(negative['image_path'], '/tmp/negative.jpg');

    final reports = await datasource.getReports();
    expect(reports, hasLength(1));
    expect(reports.first['total_products'], 1);
  });
}
