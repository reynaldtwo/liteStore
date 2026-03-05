import 'package:flutter_test/flutter_test.dart';
import 'package:nubiqta/features/reports/domain/entities/report_record.dart';
import 'package:nubiqta/features/reports/domain/services/report_stats_calculator.dart';

void main() {
  const calculator = ReportStatsCalculator();

  test('computes increases, decreases and minimum breach percentage', () {
    final baseline = ReportRecord(
      id: 1,
      generatedAt: DateTime(2026),
      totalProducts: 2,
      totalQuantity: 7,
      totalCost: 3,
      totalSale: 5,
      productsSnapshot: '''
      [
        {"id":1,"name":"Rice","quantity":5,"minimumStock":2},
        {"id":2,"name":"Sugar","quantity":2,"minimumStock":1}
      ]
      ''',
    );
    final current = ReportRecord(
      id: 2,
      generatedAt: DateTime(2026, 1, 2),
      totalProducts: 3,
      totalQuantity: 6,
      totalCost: 4,
      totalSale: 7,
      productsSnapshot: '''
      [
        {"id":1,"name":"Rice","quantity":3,"minimumStock":4},
        {"id":2,"name":"Sugar","quantity":3,"minimumStock":1},
        {"id":3,"name":"Oil","quantity":0,"minimumStock":2}
      ]
      ''',
    );

    final stats = calculator.compare(current: current, baseline: baseline);

    expect(stats.totalProductsDelta, 1);
    expect(stats.totalQuantityDelta, -1);
    expect(stats.totalCostDelta, 1);
    expect(stats.totalSaleDelta, 2);
    expect(stats.productsIncreased, 1);
    expect(stats.productsDecreased, 1);
    expect(stats.productsUnchanged, 0);
    expect(stats.productsAdded, 1);
    expect(stats.productsRemoved, 0);
    expect(stats.productsWithMinimum, 3);
    expect(stats.productsBelowMinimum, 2);
    expect(stats.minimumBreachPercentage, closeTo(66.66, 0.2));
  });

  test('returns zeroed movement values when snapshots are invalid json', () {
    final baseline = ReportRecord(
      id: 1,
      generatedAt: DateTime(2026),
      totalProducts: 1,
      totalQuantity: 1,
      totalCost: 1,
      totalSale: 1,
      productsSnapshot: 'invalid',
    );
    final current = ReportRecord(
      id: 2,
      generatedAt: DateTime(2026, 1, 2),
      totalProducts: 1,
      totalQuantity: 2,
      totalCost: 2,
      totalSale: 3,
      productsSnapshot: '[]',
    );

    final stats = calculator.compare(current: current, baseline: baseline);

    expect(stats.productsIncreased, 0);
    expect(stats.productsDecreased, 0);
    expect(stats.productsUnchanged, 0);
    expect(stats.productsAdded, 0);
    expect(stats.productsRemoved, 0);
    expect(stats.productsWithMinimum, 0);
    expect(stats.productsBelowMinimum, 0);
  });
}
