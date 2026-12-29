import 'package:flutter/services.dart';

import 'key_value_store.dart';

KeyValueStore createStore() => NativeStore();

class NativeStore implements KeyValueStore {
  static const channel = MethodChannel('visa_quest/storage');
  @override
  Future<String?> read(String key) =>
      channel.invokeMethod<String>('read', {'key': key});
  @override
  Future<void> write(String key, String value) =>
      channel.invokeMethod<void>('write', {'key': key, 'value': value});
}
