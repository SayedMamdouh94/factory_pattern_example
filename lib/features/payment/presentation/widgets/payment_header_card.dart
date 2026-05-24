import 'package:flutter/material.dart';

import '../../models/payment_type.dart';

class PaymentHeaderCard extends StatelessWidget {
  final PaymentType paymentType;
  final double amount;

  const PaymentHeaderCard({
    super.key,
    required this.paymentType,
    required this.amount,
  });

  IconData _getPaymentIcon() {
    if (paymentType == PaymentType.card) return Icons.credit_card;
    if (paymentType == PaymentType.wallet) return Icons.account_balance_wallet;
    return Icons.local_shipping;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E1E1E), Color(0xFF3A3A3A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(_getPaymentIcon(), color: const Color(0xFFFFB347), size: 36),
          const SizedBox(height: 18),
          Text(
            paymentType.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            paymentType.subtitle,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Amount: ', style: TextStyle(color: Colors.white70)),
                Text(
                  '${amount.toStringAsFixed(0)} EGP',
                  style: const TextStyle(
                    color: Color(0xFFFFB347),
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
