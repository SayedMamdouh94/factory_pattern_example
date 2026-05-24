import 'package:flutter/material.dart';

import '../../../../core/widgets/app_section_card.dart';

class RestaurantCard extends StatelessWidget {
  const RestaurantCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppSectionCard(
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF3E0),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Center(
              child: Text('🍽️', style: TextStyle(fontSize: 30)),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Burger House',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 4),
                Text(
                  'Delivery in 25 - 35 min',
                  style: TextStyle(color: Color(0xFF777777), fontSize: 14),
                ),
              ],
            ),
          ),
          const Icon(Icons.verified, color: Color(0xFF2E7D32)),
        ],
      ),
    );
  }
}
