import 'package:in_app_purchase/in_app_purchase.dart';
import 'iap_repository.dart';

class MockIapRepository implements IapRepository {
  final List<ProductDetails> _products = [
    ProductDetails(
      id: 'mock_premium',
      title: 'Premium Monthly',
      description: 'Unlock premium features',
      price: '50.000₫',
      rawPrice: 50000,
      currencyCode: 'VND',
    ),
  ];

  @override
  Future<void> init() async {}

  @override
  List<ProductDetails> get products => _products;

  @override
  Future<void> buy(ProductDetails product) async {
    await Future.delayed(const Duration(seconds: 1));
    print('MOCK PURCHASE SUCCESS');
  }
}
