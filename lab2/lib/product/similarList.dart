import 'package:flutter/material.dart';
import 'package:lab2/data/models/product/product.dart';
import 'package:lab2/data/models/product/similar_product.dart';
import 'package:lab2/product/product.dart';

import '../widget_models/productCard.dart';

class SimilarList extends StatelessWidget {
  final List<SimilarProduct> products;

  const SimilarList({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 227,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index){
          final product = products[index];
          return ProductCard(
            imageUrl: product.imageUrl,
            name: product.name,
            price: '${product.currency} ${product.price.toStringAsFixed(2)}',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProductPage(productId: product.id),
              ),
            ),
          );
        },
      ),
    );
  }
}