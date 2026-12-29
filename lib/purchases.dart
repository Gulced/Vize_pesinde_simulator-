import 'package:flutter/services.dart';

/// The one thing on sale: playing without adverts, bought once.
class PremiumOffer {
  const PremiumOffer({this.owned = false, this.price});
  final bool owned;

  /// As the store writes it; null while the product cannot be bought.
  final String? price;
}

abstract class Purchases {
  /// Null where nothing can be sold.
  Future<PremiumOffer?> offer();
  Future<bool> buy();
  Future<bool> restore();
}

class NoPurchases implements Purchases {
  const NoPurchases();
  @override
  Future<PremiumOffer?> offer() async => null;
  @override
  Future<bool> buy() async => false;
  @override
  Future<bool> restore() async => false;
}

/// StoreKit, through the app delegate. Apple keeps the record of who bought.
class SystemPurchases implements Purchases {
  const SystemPurchases();
  static const _channel = MethodChannel('visa_quest/premium');

  @override
  Future<PremiumOffer?> offer() async {
    try {
      final reply = await _channel.invokeMapMethod<String, Object?>('offer');
      if (reply == null) return null;
      return PremiumOffer(
        owned: reply['owned'] == true,
        price: reply['price'] as String?,
      );
    } catch (_) {
      return null;
    }
  }

  Future<bool> _ask(String method) async {
    try {
      return await _channel.invokeMethod<bool>(method) ?? false;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> buy() => _ask('buy');
  @override
  Future<bool> restore() => _ask('restore');
}
