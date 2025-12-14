import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'iap_repository.dart';

class IapProvider extends ChangeNotifier {
  final IapRepository repo;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  bool premium = false;
  bool loading = false;

  IapProvider(this.repo);

  Future<void> init() async {
    loading = true;
    notifyListeners();

    // 🔐 LOAD PREMIUM FROM SECURE STORAGE
    final saved = await _storage.read(key: 'is_premium');
    premium = saved == 'true';

    await repo.init();

    loading = false;
    notifyListeners();
  }

  List<ProductDetails> get products => repo.products;

  Future<void> buy(ProductDetails product) async {
    await repo.buy(product);

    // ✅ SET PREMIUM
    premium = true;

    // 🔐 SAVE PREMIUM
    await _storage.write(key: 'is_premium', value: 'true');

    notifyListeners();
  }

  // 🧪 OPTIONAL: reset để test
  Future<void> resetPremium() async {
    premium = false;
    await _storage.delete(key: 'is_premium');
    notifyListeners();
  }
}
