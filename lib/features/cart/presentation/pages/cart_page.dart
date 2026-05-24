import 'package:flutter/material.dart';

import '../../../../features/cart/data/dummy_cart_data.dart';
import '../../../../features/payment/models/payment_type.dart';
import '../../../../features/payment/presentation/pages/payment_page.dart';
import '../widgets/cart_header.dart';
import '../widgets/cart_item_tile.dart';
import '../widgets/order_summary_card.dart';
import '../widgets/payment_method_tile.dart';
import '../widgets/restaurant_card.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  double get subtotal =>
      dummyCartItems.fold(0, (sum, item) => sum + item.total);

  double get deliveryFee => 25;

  double get total => subtotal + deliveryFee;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const CartHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const RestaurantCard(),
                    const SizedBox(height: 18),
                    CartItemTile(items: dummyCartItems),
                    const SizedBox(height: 18),
                    OrderSummaryCard(
                      subtotal: subtotal,
                      deliveryFee: deliveryFee,
                      total: total,
                    ),
                    const SizedBox(height: 18),
                    _buildPaymentSection(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Choose Payment Method',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 12),
        PaymentMethodTile(
          type: PaymentType.card,
          icon: Icons.credit_card,
          onTap: () => _openPaymentPage(context, PaymentType.card),
        ),
        PaymentMethodTile(
          type: PaymentType.wallet,
          icon: Icons.account_balance_wallet,
          onTap: () => _openPaymentPage(context, PaymentType.wallet),
        ),
        PaymentMethodTile(
          type: PaymentType.cash,
          icon: Icons.local_shipping,
          onTap: () => _openPaymentPage(context, PaymentType.cash),
        ),
      ],
    );
  }

  void _openPaymentPage(BuildContext context, PaymentType type) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentPage(paymentType: type, amount: total),
      ),
    );
  }
}
