import 'package:flutter/material.dart';

import '../../../../core/widgets/app_primary_button.dart';
import '../../models/payment_result.dart';
import '../widgets/receipt_details_card.dart';

class PaymentResultPage extends StatelessWidget {
  final PaymentResult result;

  const PaymentResultPage({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const Spacer(),
              ReceiptDetailsCard(result: result),
              const Spacer(),
              AppPrimaryButton(
                label: 'Back to Home',
                backgroundColor: const Color(0xFF1E1E1E),
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
