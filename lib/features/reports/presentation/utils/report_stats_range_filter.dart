import 'package:nubiqta/features/reports/domain/entities/report_record.dart';

/// Filters report records by an optional inclusive date range.
List<ReportRecord> filterReportsByRange({
  required List<ReportRecord> reports,
  DateTime? startDate,
  DateTime? endDate,
}) {
  final start = startDate == null ? null : _startOfDay(startDate);
  final end = endDate == null ? null : _endOfDay(endDate);

  return reports
      .where((report) {
        final generatedAt = report.generatedAt;
        if (start != null && generatedAt.isBefore(start)) return false;
        if (end != null && generatedAt.isAfter(end)) return false;
        return true;
      })
      .toList(growable: false);
}

DateTime _startOfDay(DateTime value) {
  return DateTime(value.year, value.month, value.day);
}

DateTime _endOfDay(DateTime value) {
  return DateTime(value.year, value.month, value.day, 23, 59, 59, 999);
}
