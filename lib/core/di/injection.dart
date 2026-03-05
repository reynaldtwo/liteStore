import 'package:nubiqta/core/db/nubiqta_local_datasource.dart';
import 'package:nubiqta/core/feedback/haptic_service.dart';
import 'package:nubiqta/core/feedback/system_haptic_service.dart';
import 'package:nubiqta/features/inventory/data/repositories/inventory_repository.dart';
import 'package:nubiqta/features/inventory/domain/repositories/i_inventory_repository.dart';
import 'package:nubiqta/features/profile/data/repositories/profile_repository.dart';
import 'package:nubiqta/features/profile/domain/repositories/i_profile_repository.dart';
import 'package:nubiqta/features/reports/data/repositories/reports_repository.dart';
import 'package:nubiqta/features/reports/domain/repositories/i_reports_repository.dart';
import 'package:nubiqta/features/settings/data/repositories/settings_repository.dart';
import 'package:nubiqta/features/settings/domain/repositories/i_settings_repository.dart';

/// Defines the Injection type.
class Injection {
  /// Creates a Injection.
  factory Injection() {
    _instance ??= Injection._();
    return _instance!;
  }

  Injection._();

  static Injection? _instance;

  NubiqtaLocalDatasource? _datasource;
  ISettingsRepository? _settingsRepository;
  IProfileRepository? _profileRepository;
  IInventoryRepository? _inventoryRepository;
  IReportsRepository? _reportsRepository;
  IHapticService? _hapticService;

  /// Returns datasource.
  NubiqtaLocalDatasource get datasource {
    _datasource ??= NubiqtaLocalDatasource();
    return _datasource!;
  }

  /// Returns settings Repository.
  ISettingsRepository get settingsRepository {
    _settingsRepository ??= SettingsRepository();
    return _settingsRepository!;
  }

  /// Returns profile Repository.
  IProfileRepository get profileRepository {
    _profileRepository ??= ProfileRepository(datasource: datasource);
    return _profileRepository!;
  }

  /// Returns inventory Repository.
  IInventoryRepository get inventoryRepository {
    _inventoryRepository ??= InventoryRepository(datasource: datasource);
    return _inventoryRepository!;
  }

  /// Returns reports Repository.
  IReportsRepository get reportsRepository {
    _reportsRepository ??= ReportsRepository(datasource: datasource);
    return _reportsRepository!;
  }

  /// Returns haptic Service.
  IHapticService get hapticService {
    _hapticService ??= SystemHapticService();
    return _hapticService!;
  }
}
