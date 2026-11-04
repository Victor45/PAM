import 'package:flutter/material.dart';

import '../models/productCard.dart';
import '../product/product.dart';

class ProductList extends StatelessWidget {
  const ProductList({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProductPage()),
        );
      },
      child: SizedBox(
        height: 227,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.only(left: 32),
          children: const [
            ProductCard(
              image: 'assets/images/sweater.png',
              name: 'Turtleneck Sweater',
              price: '\$ 39.99',
            ),
            SizedBox(width: 16),
            ProductCard(
              image: 'assets/images/dress.png',
              name: 'Long Sleeve Dress',
              price: '\$ 45.00',
            ),
            SizedBox(width: 16),
            ProductCard(
              image: 'assets/images/pants.png',
              name: 'Sportwear Set',
              price: '\$ 80.00',
            ),
            ProductCard(
              image: 'assets/images/elegant_dress.png',
              name: 'Elegant Dress',
              price: '\$ 75.00',
            ),
          ],
        ),
      ),
    );
  }
}
