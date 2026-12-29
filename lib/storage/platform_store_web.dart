import 'package:web/web.dart' as web;

import 'key_value_store.dart';

KeyValueStore createStore() => BrowserStore();

class BrowserStore implements KeyValueStore {
  @override
  Future<String?> read(String key) async =>
      web.window.localStorage.getItem(key);
  @override
  Future<void> write(String key, String value) async {
    web.window.localStorage.setItem(key, value);
  }
}
