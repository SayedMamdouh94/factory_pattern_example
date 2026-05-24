import 'package:flutter/material.dart';

import '../../../../core/widgets/app_info_box.dart';

class CashPaymentForm extends StatelessWidget {
  final TextEditingController addressController;

  const CashPaymentForm({super.key, required this.addressController});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Delivery Confirmation',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: addressController,
          maxLines: 3,
          validator: (value) {
            if (value == null || value.trim().length < 5) {
              return 'Please enter your delivery address';
            }
            return null;
          },
          decoration: InputDecoration(
            labelText: 'Delivery Address',
            hintText: 'Building, street, area',
            prefixIcon: const Icon(Icons.location_on),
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
          icon: Icons.payments,
          text: 'You will pay the courier when your order arrives.',
        ),
      ],
    );
  }
}
