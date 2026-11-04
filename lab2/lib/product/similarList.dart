import 'package:flutter/material.dart';

import '../models/productCard.dart';

class SimilarList extends StatelessWidget {
  const SimilarList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 227,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          ProductCard(
            image: 'assets/images/crop_hoodie.png',
            name: 'Rise Crop Hoodie',
            price: '\$ 43.00',
          ),
          SizedBox(width: 16),
          ProductCard(
            image: 'assets/images/crop_top.png',
            name: 'Gym Crop Top',
            price: '\$ 39.99',
          ),
          SizedBox(width: 16),
          ProductCard(
            image: 'assets/images/sweatshirt.png',
            name: 'Sport Sweatshirt',
            price: '\$ 47.99',
          ),
        ],
      ),
    );
  }
}