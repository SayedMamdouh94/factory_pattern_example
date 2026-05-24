import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../features/cart/presentation/pages/cart_page.dart';

class CheckoutDemoApp extends StatelessWidget {
  const CheckoutDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Checkout Demo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const CartPage(),
    );
  }
}
