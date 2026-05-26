import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'payment_service.dart';

class PaymentProvider extends ChangeNotifier {
  final PaymentService _service;
  MembershipTier _tier = MembershipTier.free;
  bool _isLoading = false;

  PaymentProvider(this._service);

  MembershipTier get tier => _tier;
  bool get isPremium => _tier == MembershipTier.premium;
  bool get isLoading => _isLoading;

  Future<void> initialize() async {
    try {
      _tier = await _service.getCurrentTier();
    } catch (_) {
      _tier = MembershipTier.free;
    }
    notifyListeners();
  }

  Future<void> refreshTier() async {
    _isLoading = true;
    notifyListeners();
    try {
      _tier = await _service.getCurrentTier();
    } catch (_) {}
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> purchase(Package package) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _service.purchase(package);
      _tier = MembershipTier.premium;
      return true;
    } catch (_) {
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> restore() async {
    _isLoading = true;
    notifyListeners();
    try {
      final info = await _service.restore();
      _tier = info.entitlements.active.containsKey('premium')
          ? MembershipTier.premium
          : MembershipTier.free;
      return _tier == MembershipTier.premium;
    } catch (_) {
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> isEntitled(String entitlementId) async =>
      _service.checkEntitlement(entitlementId);
}
