import 'package:nubiqta/features/reports/domain/entities/report_record.dart';

/// Defines the IReportsRepository type.
abstract class IReportsRepository {
  /// Save.
  Future<void> save(ReportDraft draft);

  /// List.
  Future<List<ReportRecord>> list();
}
