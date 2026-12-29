// The game without adverts, for store screenshots only:
// `flutter build ios --simulator -t tool/screenshots_main.dart`.
import 'package:flutter/material.dart';
import 'package:visa_quest/main.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const VisaQuest(intro: true));
}
