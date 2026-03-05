/// Defines the IHapticService type.
abstract class IHapticService {
  /// Selection.
  Future<void> selection();

  /// Success.
  Future<void> success();

  /// Warning.
  Future<void> warning();

  /// Error.
  Future<void> error();
}
