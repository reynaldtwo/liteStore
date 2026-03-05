import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nubiqta/core/db/nubiqta_local_datasource.dart';
import 'package:nubiqta/features/reports/data/repositories/reports_repository.dart';
import 'package:nubiqta/features/reports/domain/entities/report_record.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late NubiqtaLocalDatasource datasource;
  late ReportsRepository repository;
  late Directory tempDir;

  setUp(() async {
    sqfliteFfiInit();
    tempDir = await Directory.systemTemp.createTemp(
      'nubiqta_reports_repo_test',
    );

    datasource = NubiqtaLocalDatasource(
      databaseFactory: databaseFactoryFfi,
      databasePath: tempDir.path,
    );
    repository = ReportsRepository(datasource: datasource);

    await datasource.database;
  });

  tearDown(() async {
    await datasource.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('saves and lists reports from local database', () async {
    await repository.save(
      ReportDraft(
        generatedAt: DateTime(2026, 1, 1, 10),
        totalProducts: 2,
        totalQuantity: 5,
        totalCost: 4.5,
        totalSale: 8.5,
        productsSnapshot: '[{"id":1,"name":"Rice"}]',
      ),
    );

    final reports = await repository.list();
    expect(reports, hasLength(1));
    expect(reports.first.totalProducts, 2);
    expect(reports.first.totalSale, 8.5);
  });

  test('rejects an empty products snapshot', () async {
    expect(
      () => repository.save(
        ReportDraft(
          generatedAt: DateTime(2026, 1, 1, 10),
          totalProducts: 1,
          totalQuantity: 1,
          totalCost: 1,
          totalSale: 2,
          productsSnapshot: '   ',
        ),
      ),
      throwsA(isA<ArgumentError>()),
    );
  });
}
