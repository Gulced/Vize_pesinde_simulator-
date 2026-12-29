import '../l10n/app_localizations.dart';

/// Every amount in the game is in euros. [signed] marks a gain with a plus.
String euro(AppLocalizations l, int amount, {bool signed = false}) {
  final sign = amount < 0
      ? '−'
      : signed && amount > 0
      ? '+'
      : '';
  return '$sign${l.money('${amount.abs()}')}';
}
