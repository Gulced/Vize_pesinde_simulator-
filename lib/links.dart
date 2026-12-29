import 'package:flutter/services.dart';

/// Privacy, security and support, as given to the App Store.
const privacyPage =
    'https://docs.google.com/document/d/1pe2E1HCSHV2L9eHBL7CT_IS0wQR6_9Kkk6zbbrh9D5w/edit?usp=sharing';

/// Opens a page of ours in the browser; false if it could not.
Future<bool> openPage(String address) async {
  try {
    return await const MethodChannel('visa_quest/link')
            .invokeMethod<bool>('open', address) ??
        false;
  } catch (_) {
    return false;
  }
}
