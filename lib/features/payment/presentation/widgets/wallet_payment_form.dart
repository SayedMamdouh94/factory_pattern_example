import 'package:flutter/material.dart';

import '../../../../core/widgets/app_info_box.dart';

class WalletPaymentForm extends StatelessWidget {
  final TextEditingController phoneNumberController;

  const WalletPaymentForm({super.key, required this.phoneNumberController});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Wallet Details',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: phoneNumberController,
          keyboardType: TextInputType.phone,
          validator: (value) {
            if (value == null || value.trim().length < 10) {
              return 'Please enter a valid phone number';
            }
            return null;
          },
          decoration: InputDecoration(
            labelText: 'Wallet Phone Number',
            hintText: '01xxxxxxxxx',
            prefixIcon: const Icon(Icons.phone_android),
            filled: true,
            fillColor: const Color(0xFFF8F7F4),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 14),
        const AppInfoBox(
          icon: Icons.sms,
          text: 'A confirmation request will be sent to your wallet.',
        ),
      ],
    );
  }
}
