import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubiqta/core/feedback/haptic_service.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/inventory/domain/repositories/i_inventory_repository.dart';
import 'package:nubiqta/features/reports/domain/entities/report_record.dart';
import 'package:nubiqta/features/reports/domain/repositories/i_reports_repository.dart';
import 'package:nubiqta/features/reports/presentation/pages/reports_page.dart';
import 'package:nubiqta/l10n/l10n.dart';

class _FakeInventoryRepository implements IInventoryRepository {
  @override
  Future<double> adjustStock({
    required int productId,
    required double delta,
  }) async => 0;

  @override
  Future<int> create(ProductDraft draft) async => 1;

  @override
  Future<void> delete(int productId) async {}

  @override
  Future<List<Product>> list({String? query}) async => const [];

  @override
  Future<void> update(Product product) async {}
}

class _FakeReportsRepository implements IReportsRepository {
  _FakeReportsRepository(this._reports);

  final List<ReportRecord> _reports;

  @override
  Future<List<ReportRecord>> list() async => _reports;

  @override
  Future<void> save(ReportDraft draft) async {}
}

class _FakeHapticService implements IHapticService {
  @override
  Future<void> error() async {}

  @override
  Future<void> selection() async {}

  @override
  Future<void> success() async {}

  @override
  Future<void> warning() async {}
}

void main() {
  testWidgets(
    'opens saved report detail from history when inventory is empty',
    (
      tester,
    ) async {
      final report = ReportRecord(
        id: 1,
        generatedAt: DateTime(2026, 3, 1, 10),
        totalProducts: 1,
        totalQuantity: 5,
        totalCost: 2,
        totalSale: 3,
        productsSnapshot: jsonEncode([
          {
            'id': 10,
            'name': 'Rice',
            'quantity': 5,
            'costPrice': 2,
            'salePrice': 3,
            'minimumStock': 2,
          },
        ]),
      );

      await tester.pumpWidget(
        MultiRepositoryProvider(
          providers: [
            RepositoryProvider<IInventoryRepository>.value(
              value: _FakeInventoryRepository(),
            ),
            RepositoryProvider<IReportsRepository>.value(
              value: _FakeReportsRepository([report]),
            ),
            RepositoryProvider<IHapticService>.value(
              value: _FakeHapticService(),
            ),
          ],
          child: const MaterialApp(
            locale: Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ReportsPage(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('Saved reports'), findsOneWidget);
      expect(find.byType(InputChip), findsOneWidget);

      await tester.tap(find.byType(InputChip).first);
      await tester.pumpAndSettle();

      expect(find.text('Saved report details'), findsOneWidget);
      expect(find.text('Rice'), findsOneWidget);
    },
  );
}
