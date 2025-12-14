import 'package:in_app_purchase/in_app_purchase.dart';

abstract class IapRepository {
  Future<void> init();
  List<ProductDetails> get products;
  Future<void> buy(ProductDetails product);
}
