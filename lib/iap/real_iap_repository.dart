import 'dart:async';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'iap_repository.dart';

class RealIapRepository implements IapRepository {
  final _iap = InAppPurchase.instance;
  final Set<String> _ids = {'premium_month'};
  late StreamSubscription<List<PurchaseDetails>> _sub;

  final List<ProductDetails> _products = [];

  @override
  List<ProductDetails> get products => _products;

  @override
  Future<void> init() async {
    final available = await _iap.isAvailable();
    if (!available) return;

    final response = await _iap.queryProductDetails(_ids);
    _products.addAll(response.productDetails);

    _sub = _iap.purchaseStream.listen((purchases) {
      for (final p in purchases) {
        if (p.status == PurchaseStatus.purchased) {
          _iap.completePurchase(p);
        }
      }
    });
  }

  @override
  Future<void> buy(ProductDetails product) async {
    final param = PurchaseParam(productDetails: product);
    await _iap.buyNonConsumable(purchaseParam: param);
  }
}
