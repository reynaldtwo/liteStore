import 'package:equatable/equatable.dart';

/// Defines the UserProfile type.
class UserProfile extends Equatable {
  /// Creates a UserProfile.
  const UserProfile({
    required this.personName,
    this.businessName,
  });

  /// User Profile.
  static const empty = UserProfile(personName: '');

  /// Stores person Name.
  final String personName;

  /// Stores business Name.
  final String? businessName;

  /// Copy With.
  UserProfile copyWith({
    String? personName,
    String? businessName,
  }) {
    return UserProfile(
      personName: personName ?? this.personName,
      businessName: businessName ?? this.businessName,
    );
  }

  @override
  List<Object?> get props => [personName, businessName];
}
