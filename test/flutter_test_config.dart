import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

/// Ambient scenes loop forever, so tests run with motion reduced; otherwise
/// pumpAndSettle would never return.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized()
        .platformDispatcher
        .accessibilityFeaturesTestValue = const FakeAccessibilityFeatures(
      disableAnimations: true,
    );
  });
  await testMain();
}
