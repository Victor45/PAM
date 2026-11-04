import 'package:flutter/material.dart';

import '../models/recommendedCard.dart';

class RecommendedList extends StatelessWidget {
  const RecommendedList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 66,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 32),
        children: const [
          RecommendedCard(
            image: 'assets/images/hoodie.png',
            name: 'White fashion hoodie',
            price: '\$ 29.00',
          ),
          SizedBox(width: 22),
          RecommendedCard(
            image: 'assets/images/tshirt.png',
            name: 'Cotton T-Shirt',
            price: '\$ 30.00',
          ),
        ],
      ),
    );
  }
}