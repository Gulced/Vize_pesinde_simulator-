import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/l10n/app_localizations.dart';
import 'package:visa_quest/ui/money.dart';

void main() {
  test('amounts are written in euros, the way each language writes them', () {
    final tr = lookupAppLocalizations(const Locale('tr'));
    final en = lookupAppLocalizations(const Locale('en'));
    expect(euro(tr, 250), '250 €');
    expect(euro(en, 250), '€250');
    expect(euro(tr, -15), '−15 €');
    expect(euro(en, -15), '−€15');
    expect(euro(en, 40, signed: true), '+€40');
  });

  test('no price is left without its currency', () {
    for (final locale in ['tr', 'en']) {
      final l = lookupAppLocalizations(Locale(locale));
      for (final text in [
        l.overtimeDetail(225),
        l.appointmentDetail,
        l.appointmentDynamic(250, 14),
        l.familyDetail,
        l.friendDetail,
        l.costLine(15, 6),
        l.tripCost(384, 3),
        l.pathAppealHint(165, 14, 30),
      ]) {
        expect(text, contains('€'), reason: text);
        expect(text, isNot(matches(r'\d (bütçe|budget)')), reason: text);
      }
    }
  });
}
