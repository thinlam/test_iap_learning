import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'iap_repository.dart';

class IapProvider extends ChangeNotifier {
  final IapRepository repo;

  bool premium = false;
  bool loading = false;

  IapProvider(this.repo);

  Future<void> init() async {
    loading = true;
    notifyListeners();

    await repo.init();

    loading = false;
    notifyListeners();
  }

  List<ProductDetails> get products => repo.products;

  Future<void> buy(ProductDetails product) async {
    await repo.buy(product);
    premium = true;
    notifyListeners();
  }
}
