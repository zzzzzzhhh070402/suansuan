import 'package:purchases_flutter/purchases_flutter.dart';

enum MembershipTier { free, premium }

class PaymentService {
  bool _initialized = false;

  Future<void> initialize({String? apiKey}) async {
    if (_initialized) return;
    if (apiKey != null) {
      await Purchases.configure(
        PurchasesConfiguration(apiKey)
          ..appUserID = null,
      );
    }
    _initialized = true;
  }

  Future<MembershipTier> getCurrentTier() async {
    if (!_initialized) return MembershipTier.free;
    try {
      final info = await Purchases.getCustomerInfo();
      if (info.entitlements.active.containsKey('premium')) {
        return MembershipTier.premium;
      }
    } catch (_) {}
    return MembershipTier.free;
  }

  Future<List<Package>> getPackages() async {
    if (!_initialized) return [];
    try {
      final offerings = await Purchases.getOfferings();
      return offerings.current?.availablePackages ?? [];
    } catch (_) {
      return [];
    }
  }

  Future<CustomerInfo> purchase(Package package) async {
    return Purchases.purchasePackage(package);
  }

  Future<CustomerInfo> restore() async {
    return Purchases.restorePurchases();
  }

  Future<bool> checkEntitlement(String entitlementId) async {
    if (!_initialized) return false;
    try {
      final info = await Purchases.getCustomerInfo();
      return info.entitlements.active.containsKey(entitlementId);
    } catch (_) {
      return false;
    }
  }

  void dispose() {}
}
