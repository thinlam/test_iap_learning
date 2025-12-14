import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'iap/iap_page.dart';
import 'iap/iap_provider.dart';
import 'iap/mock_iap_repository.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => IapProvider(MockIapRepository())..init(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: IapPage());
  }
}
