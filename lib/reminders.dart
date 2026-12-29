import 'package:flutter/services.dart';

/// Local notifications, scheduled on the phone itself.
abstract class Reminders {
  /// False when the player or the system says no.
  Future<bool> schedule(String id, String title, String body, Duration after);
  Future<void> cancel(String id);
}

class SystemReminders implements Reminders {
  const SystemReminders();
  static const _channel = MethodChannel('visa_quest/notify');

  @override
  Future<bool> schedule(
    String id,
    String title,
    String body,
    Duration after,
  ) async {
    try {
      return await _channel.invokeMethod<bool>('schedule', {
            'id': id,
            'title': title,
            'body': body,
            'seconds': after.inSeconds,
          }) ??
          false;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> cancel(String id) async {
    try {
      await _channel.invokeMethod<void>('cancel', {'id': id});
    } catch (_) {
      // Nothing was scheduled where there are no notifications.
    }
  }
}
