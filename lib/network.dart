import 'package:flutter/services.dart';

/// Whether the phone has a connection. The game is paid for by adverts, so it
/// is played online.
abstract class Network {
  Future<bool> online();
}

class SystemNetwork implements Network {
  const SystemNetwork();
  static const _channel = MethodChannel('visa_quest/network');

  @override
  Future<bool> online() async {
    try {
      return await _channel.invokeMethod<bool>('online') ?? true;
    } catch (_) {
      // Where the question cannot be asked, nobody is locked out.
      return true;
    }
  }
}
