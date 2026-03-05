import 'package:nubiqta/core/db/nubiqta_local_datasource.dart';
import 'package:nubiqta/features/reports/domain/entities/report_record.dart';
import 'package:nubiqta/features/reports/domain/repositories/i_reports_repository.dart';

/// Defines the ReportsRepository type.
class ReportsRepository implements IReportsRepository {
  /// Creates a ReportsRepository.
  ReportsRepository({required NubiqtaLocalDatasource datasource})
    : _datasource = datasource;

  final NubiqtaLocalDatasource _datasource;

  @override
  Future<void> save(ReportDraft draft) async {
    final snapshot = draft.productsSnapshot.trim();
    if (snapshot.isEmpty) {
      throw ArgumentError.value(draft.productsSnapshot, 'productsSnapshot');
    }

    await _datasource.insertReport({
      'generated_at': draft.generatedAt.millisecondsSinceEpoch,
      'total_products': draft.totalProducts,
      'total_quantity': _normalize(draft.totalQuantity),
      'total_cost': _normalize(draft.totalCost),
      'total_sale': _normalize(draft.totalSale),
      'products_snapshot': snapshot,
    });
  }

  @override
  Future<List<ReportRecord>> list() async {
    final rows = await _datasource.getReports();
    return rows.map(_fromMap).toList();
  }

  ReportRecord _fromMap(Map<String, Object?> map) {
    return ReportRecord(
      id: _requiredValue<int>(map, 'id'),
      generatedAt: DateTime.fromMillisecondsSinceEpoch(
        _requiredValue<int>(map, 'generated_at'),
      ),
      totalProducts: _requiredValue<int>(map, 'total_products'),
      totalQuantity: _requiredValue<num>(map, 'total_quantity').toDouble(),
      totalCost: _requiredValue<num>(map, 'total_cost').toDouble(),
      totalSale: _requiredValue<num>(map, 'total_sale').toDouble(),
      productsSnapshot: _requiredValue<String>(map, 'products_snapshot'),
    );
  }

  double _normalize(double value) {
    return double.parse(value.toStringAsFixed(3));
  }

  T _requiredValue<T>(Map<String, Object?> map, String key) {
    final value = map[key];
    if (value is T) return value;
    throw StateError('Missing or invalid "$key" in report row.');
  }
}
