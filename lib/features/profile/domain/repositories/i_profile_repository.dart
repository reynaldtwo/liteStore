import 'package:nubiqta/features/profile/domain/entities/user_profile.dart';

/// Defines the IProfileRepository type.
abstract class IProfileRepository {
  /// Get Profile.
  Future<UserProfile> getProfile();

  /// Save Profile.
  Future<void> saveProfile(UserProfile profile);
}
