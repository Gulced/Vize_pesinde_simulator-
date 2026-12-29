import 'key_value_store.dart';
import 'platform_store_native.dart'
    if (dart.library.js_interop) 'platform_store_web.dart'
    as platform;

KeyValueStore createPlatformStore() => platform.createStore();
