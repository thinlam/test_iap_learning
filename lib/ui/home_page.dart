import 'package:flutter/material.dart';
import '../secure_storage/secure_storage_service.dart';
import '../auth/auth_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AuthService _authService = AuthService();

  String tokenStatus = 'NOT LOGGED IN';
  bool isPremium = false;

  Future<void> loadData() async {
    final token = await SecureStorageService.read(
      SecureStorageService.keyToken,
    );
    final premium = await SecureStorageService.read(
      SecureStorageService.keyPremium,
    );

    setState(() {
      tokenStatus = token ?? 'NOT LOGGED IN';
      isPremium = premium == 'true';
    });
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Secure Storage Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('TOKEN: $tokenStatus'),
            const SizedBox(height: 8),
            Text(
              isPremium ? '✔ PREMIUM ACTIVE' : '✘ NOT PREMIUM',
              style: TextStyle(
                color: isPremium ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await _authService.login();
                await loadData();
                _show('WRITE TOKEN SUCCESS');
              },
              child: const Text('LOGIN (WRITE TOKEN)'),
            ),

            /// 🔵 BUY PREMIUM → HIỆN POPUP
            ElevatedButton(
              onPressed: () => _showMockPurchaseDialog(context),
              child: const Text('BUY PREMIUM'),
            ),

            ElevatedButton(
              onPressed: () async {
                await _authService.logout();
                await loadData();
                _show('DELETE TOKEN & PREMIUM');
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('LOGOUT / RESET'),
            ),
          ],
        ),
      ),
    );
  }

  /// ===============================
  /// MOCK PURCHASE DIALOG (GIỐNG IAP)
  /// ===============================
  void _showMockPurchaseDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Sandbox'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'CONSUMABLE\nFLUTTER IAP EXAMPLE\nIN-APP PURCHASE',
              style: TextStyle(fontSize: 12),
            ),
            SizedBox(height: 12),
            Text('PRICE: 50.000₫'),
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

              // 🔐 WRITE PREMIUM
              await _authService.buyPremium();
              await loadData();

              // 🟢 PROOF
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('MOCK PURCHASE SUCCESS\nis_premium = true'),
                  backgroundColor: Colors.green,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _show(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
