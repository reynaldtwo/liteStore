import 'package:nubiqta/core/db/nubiqta_local_datasource.dart';
import 'package:nubiqta/features/profile/domain/entities/user_profile.dart';
import 'package:nubiqta/features/profile/domain/repositories/i_profile_repository.dart';

/// Defines the ProfileRepository type.
class ProfileRepository implements IProfileRepository {
  /// Creates a ProfileRepository.
  ProfileRepository({required NubiqtaLocalDatasource datasource})
    : _datasource = datasource;

  static const _maxPersonNameLength = 80;
  static const _maxBusinessNameLength = 120;

  final NubiqtaLocalDatasource _datasource;

  @override
  Future<UserProfile> getProfile() async {
    final row = await _datasource.getUserProfile();
    if (row == null) return UserProfile.empty;

    return UserProfile(
      personName: _requiredValue<String>(row, 'person_name'),
      businessName: row['business_name'] as String?,
    );
  }

  @override
  Future<void> saveProfile(UserProfile profile) async {
    final name = profile.personName.trim();
    if (name.isEmpty) {
      throw ArgumentError.value(profile.personName, 'personName');
    }
    if (name.length > _maxPersonNameLength) {
      throw ArgumentError.value(profile.personName, 'personName');
    }

    final businessName = profile.businessName?.trim();
    if (businessName != null && businessName.length > _maxBusinessNameLength) {
      throw ArgumentError.value(profile.businessName, 'businessName');
    }

    await _datasource.saveUserProfile(
      personName: name,
      businessName: businessName == null || businessName.isEmpty
          ? null
          : businessName,
    );
  }

  T _requiredValue<T>(Map<String, Object?> map, String key) {
    final value = map[key];
    if (value is T) return value;
    throw StateError('Missing or invalid "$key" in user profile row.');
  }
}
