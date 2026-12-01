import 'package:flutter/material.dart';
import 'package:lab2/data/models/home/feature_product.dart';

import '../widget_models/productCard.dart';
import '../product/product.dart';

class ProductList extends StatelessWidget {
  final List<FeatureProduct> products;

  const ProductList({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 227,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 32),
        itemCount: products.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final product = products[index];
          return ProductCard(
            imageUrl: product.imageUrl,
            name: product.name,
            price: '${product.currency} ${product.price.toStringAsFixed(2)}',
            //price: formatPrice(product.price, product.currency),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ProductPage(productId: product.id,)),
            ),
          );
        },
      ),
    );
  }
}
