import 'package:flutter/material.dart';
import 'package:lab2/data/models/home/recommended_product.dart';

import '../widget_models/recommendedCard.dart';

class RecommendedList extends StatelessWidget {
  final List<RecommendedProduct> products;

  const RecommendedList({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 66,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 32),
        itemCount: products.length,
        separatorBuilder: (_, __) => const SizedBox(width: 22),
        itemBuilder: (context, index) {
          final product = products[index];
          return RecommendedCard(
            imageUrl: product.imageUrl,
            name: product.name,
            price: '${product.currency} ${product.price.toStringAsFixed(2)}',
          );
        },
      ),
    );
  }
}