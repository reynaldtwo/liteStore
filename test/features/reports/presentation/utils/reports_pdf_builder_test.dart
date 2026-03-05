import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/reports/domain/entities/report_record.dart';
import 'package:nubiqta/features/reports/presentation/utils/reports_pdf_builder.dart';
import 'package:nubiqta/l10n/gen/app_localizations_en.dart';

void main() {
  final l10n = AppLocalizationsEn();
  const locale = Locale('en');

  test('buildReportsPdf generates non-empty bytes', () async {
    final bytes = await buildReportsPdf(
      l10n: l10n,
      locale: locale,
      generatedAt: DateTime(2026, 3, 5, 8),
      products: [
        Product(
          id: 1,
          name: 'Rice',
          quantity: 10,
          minimumStock: 2,
          costPrice: 3.5,
          salePrice: 5,
          createdAt: DateTime(2026, 3, 5, 8),
          updatedAt: DateTime(2026, 3, 5, 8),
        ),
      ],
    );

    expect(bytes, isNotEmpty);
  });

  test('buildSavedReportPdf generates non-empty bytes', () async {
    final report = ReportRecord(
      id: 9,
      generatedAt: DateTime(2026, 3, 5, 9),
      totalProducts: 1,
      totalQuantity: 10,
      totalCost: 3.5,
      totalSale: 5,
      productsSnapshot:
          '[{"id":1,"name":"Rice","quantity":10,"costPrice":3.5,"salePrice":5}]',
    );

    final bytes = await buildSavedReportPdf(
      l10n: l10n,
      locale: locale,
      report: report,
    );

    expect(bytes, isNotEmpty);
  });
}
