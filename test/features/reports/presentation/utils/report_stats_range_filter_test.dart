import 'package:flutter_test/flutter_test.dart';
import 'package:nubiqta/features/reports/domain/entities/report_record.dart';
import 'package:nubiqta/features/reports/presentation/utils/report_stats_range_filter.dart';

void main() {
  final reports = [
    ReportRecord(
      id: 3,
      generatedAt: DateTime(2026, 3, 10, 9),
      totalProducts: 0,
      totalQuantity: 0,
      totalCost: 0,
      totalSale: 0,
      productsSnapshot: '[]',
    ),
    ReportRecord(
      id: 2,
      generatedAt: DateTime(2026, 3, 5, 12),
      totalProducts: 0,
      totalQuantity: 0,
      totalCost: 0,
      totalSale: 0,
      productsSnapshot: '[]',
    ),
    ReportRecord(
      id: 1,
      generatedAt: DateTime(2026, 3, 1, 18),
      totalProducts: 0,
      totalQuantity: 0,
      totalCost: 0,
      totalSale: 0,
      productsSnapshot: '[]',
    ),
  ];

  test('returns all reports when no range is defined', () {
    final filtered = filterReportsByRange(reports: reports);
    expect(filtered.map((item) => item.id), [3, 2, 1]);
  });

  test('filters reports inclusively by start and end day', () {
    final filtered = filterReportsByRange(
      reports: reports,
      startDate: DateTime(2026, 3, 5),
      endDate: DateTime(2026, 3, 10),
    );

    expect(filtered.map((item) => item.id), [3, 2]);
  });

  test('supports open-ended ranges', () {
    final fromOnly = filterReportsByRange(
      reports: reports,
      startDate: DateTime(2026, 3, 5),
    );
    final toOnly = filterReportsByRange(
      reports: reports,
      endDate: DateTime(2026, 3, 5),
    );

    expect(fromOnly.map((item) => item.id), [3, 2]);
    expect(toOnly.map((item) => item.id), [2, 1]);
  });
}
