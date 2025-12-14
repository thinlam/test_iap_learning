import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'iap_provider.dart';

class IapPage extends StatelessWidget {
  const IapPage({super.key});

  @override
  Widget build(BuildContext context) {
    final iap = context.watch<IapProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('IAP Example'),
        actions: [
          // ✅ RESET BUTTON ĐÚNG CHỖ
          TextButton(
            onPressed: () => context.read<IapProvider>().resetPremium(),
            child: const Text('RESET', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: iap.loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'Products for Sale',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                if (iap.premium)
                  const Padding(
                    padding: EdgeInsets.all(12),
                    child: Text(
                      '✔ PREMIUM ACTIVE',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ...iap.products.map(
                  (p) => ListTile(
                    title: Text(p.title),
                    subtitle: Text(p.price),
                    trailing: ElevatedButton(
                      child: const Text('Buy'),
                      onPressed: () => _showMockPurchaseDialog(context, iap, p),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  void _showMockPurchaseDialog(BuildContext context, IapProvider iap, product) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Sandbox'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'CONSUMABLE\nFLUTTER IAP EXAMPLE\nIN-APP PURCHASE',
              style: TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 12),
            Text('PRICE: ${product.price}'),
          ],
        ),
        actions: [
          TextButton(
            child: const Text('Cancel'),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: const Text('Purchase'),
            onPressed: () async {
              Navigator.pop(context);

              // giả lập processing
              await Future.delayed(const Duration(seconds: 1));

              await iap.buy(product);

              // ✅ MOCK SUCCESS
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('MOCK PURCHASE SUCCESS'),
                  backgroundColor: Colors.green,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
