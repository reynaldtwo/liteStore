import 'package:flutter/services.dart';
import 'package:nubiqta/core/feedback/haptic_service.dart';

/// Defines the SystemHapticService type.
class SystemHapticService implements IHapticService {
  @override
  Future<void> selection() async {
    await HapticFeedback.selectionClick();
  }

  @override
  Future<void> success() async {
    await HapticFeedback.mediumImpact();
  }

  @override
  Future<void> warning() async {
    await HapticFeedback.heavyImpact();
  }

  @override
  Future<void> error() async {
    await HapticFeedback.vibrate();
  }
}
